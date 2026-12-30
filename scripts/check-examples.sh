#!/bin/sh
# Builds every example as a native executable, runs it, and checks its
# real answers over HTTP, WebSocket and server-sent events. Stops only the
# processes it started. Needs a Kavach compiler and runtime built from one
# commit (set KAVACH to the compiler), curl, and Node 22+ for the socket.
# Usage: KAVACH=/path/to/kavach sh scripts/check-examples.sh
# With RATH_PG_ADDRESS (host:port) and RATH_PG_PASSWORD set, 06 runs too;
# with RATH_SQLITE_LIB (the folder with SQLite's library), 07. 08 needs the
# PostgreSQL settings too, and openssl for its certificates.
# Twin: scripts/check-examples.ps1 (keep both in sync).

kavach=${KAVACH:-kavach}
cd "$(dirname "$0")/.." || exit 2
root=$(pwd)
tmp=$(mktemp -d) || exit 2
# The same folder as native Windows programs (curl, the examples) name it.
wtmp=$(cd "$tmp" && (pwd -W 2>/dev/null || pwd))
pids=""
# Wait for each to exit before removing the folder: on Windows an open
# file (07's database) can't be removed.
trap 'for p in $pids; do kill $p 2>/dev/null; done; for p in $pids; do wait $p 2>/dev/null; done; rm -rf "$tmp"' EXIT
# Stopped from outside (Ctrl-C, timeout): clean up too.
trap 'exit 1' INT TERM
fail=0
check() { # name, condition result (0 = ok)
    if [ "$2" -eq 0 ]; then echo "  ok    $1"; else echo "  FAIL  $1"; fail=1; fi
}
build() { # example folder -> executable path
    (cd "$root/examples/$1" && "$kavach" build src/main.kav -o "$tmp/$1") >"$tmp/$1.build.log" 2>&1 || { cat "$tmp/$1.build.log"; exit 1; }
}
start() { # example, port
    PORT=$2 "$tmp/$1" >"$tmp/$1-$2.log" 2>&1 &
    pids="$pids $!"
    i=0
    until curl -s -o /dev/null "http://127.0.0.1:$2/"; do
        i=$((i + 1)); [ $i -ge 60 ] && { echo "$1 did not start"; cat "$tmp/$1-$2.log"; exit 1; }
        sleep 0.25
    done
}
get() { curl -s -o "$tmp/body" -w '%{http_code}' "$@"; }

echo "== 01-hello"
build 01-hello; start 01-hello 18101
b=http://127.0.0.1:18101
[ "$(get $b/greet/anna)" = 200 ] && grep -q '"hello, anna"' "$tmp/body"; check "a typed route answers" $?
[ "$(get --path-as-is "$b/greet/%2e%2e")" = 400 ]; check "a path trick is refused" $?
[ "$(get -X POST $b/)" = 405 ]; check "a wrong method is 405" $?
[ "$(get $b/docs/openapi.json)" = 200 ] && grep -q '/greet/{name}' "$tmp/body"; check "the OpenAPI document describes the routes" $?
curl -s -D - -o /dev/null $b/ | grep -qi '^x-content-type-options: nosniff'; check "answers carry the safety headers" $?

echo "== 02-orders"
build 02-orders; start 02-orders 18102
b=http://127.0.0.1:18102
[ "$(get -X POST -H 'content-type: application/json' -d '{"item":"pen","qty":2}' $b/orders)" = 401 ]; check "sign-in is required" $?
[ "$(get -X POST -H 'authorization: Bearer demo-anna' -H 'content-type: application/json' -d '{"item":"pen","qty":2}' $b/orders)" = 201 ]; check "a signed-in order is placed" $?
[ "$(get -X POST -H 'authorization: Bearer demo-anna' -H 'content-type: application/json' -d '{"item":"pen","qty":0}' $b/orders)" = 422 ]; check "an invariant refuses bad input" $?
[ "$(get -H 'authorization: Bearer demo-liam' $b/orders)" = 200 ] && grep -q '^\[\]$' "$tmp/body"; check "another user sees none of them" $?
curl -s -D - -o /dev/null -X OPTIONS -H 'origin: https://evil.example' -H 'access-control-request-method: POST' $b/orders | grep -qi 'access-control-allow-origin'
[ $? -ne 0 ]; check "a hostile site's preflight is refused" $?

echo "== 03-services"
build 03-services
PORT=18103 "$tmp/03-services" >"$tmp/03.log" 2>&1
grep -q '^placed ' "$tmp/03.log"; check "a typed call between two services" $?

echo "== 04-chat"
build 04-chat; start 04-chat 18104
# The feed is read for 8 seconds: long enough for the chat below to be
# heard in it on a busy machine.
curl -s -N --max-time 8 http://127.0.0.1:18104/feed >"$tmp/feed" 2>/dev/null &
feed=$!
sleep 1
node -e '
const u = "ws://127.0.0.1:18104/chat";
const say = (ws, t) => ws.send(JSON.stringify({ Say: { text: t } }));
// Each client hears its own greeting once it is in the room; then a says hi to b.
const a = new WebSocket(u);
a.onopen = () => say(a, "a-in");
a.onmessage = (m) => {
  if (m.data.includes("a-in")) {
    const b = new WebSocket(u);
    b.onopen = () => say(b, "b-in");
    b.onmessage = (n) => {
      if (n.data.includes("b-in")) say(a, "hi");
      if (n.data.includes(":\"hi\"")) { console.log(n.data); process.exitCode = n.data.includes("Heard") ? 0 : 1; clearTimeout(limit); a.close(); b.close(); setTimeout(() => process.exit(), 1000).unref(); }
    };
  }
};
a.onerror = () => process.exit(1);
// Exiting while sockets close crashes Node on Windows: let it end by itself.
const limit = setTimeout(() => process.exit(1), 3000);' >"$tmp/ws" 2>&1
check "what one chat client says reaches another (a room), typed" $?
wait $feed
grep -q 'event: Hello' "$tmp/feed" && grep -q 'event: Tick' "$tmp/feed"; check "server-sent events arrive typed" $?
grep -q 'event: Said' "$tmp/feed"; check "what the chat says reaches the feed (a room)" $?

echo "== 05-shop"
build 05-shop
PUBLIC_DIR=examples/05-shop/public UPLOAD_DIR="$wtmp/uploads" PORT=18105 SESSION_KEY=AAECAwQFBgcICQoLDA0ODxAREhMUFRYXGBkaGxwdHh8= "$tmp/05-shop" >"$tmp/05.log" 2>&1 &
pids="$pids $!"
i=0; until curl -s -o /dev/null http://127.0.0.1:18105/health; do i=$((i + 1)); [ $i -ge 60 ] && { cat "$tmp/05.log"; exit 1; }; sleep 0.25; done
b=http://127.0.0.1:18105
json='content-type: application/json'
[ "$(get -X POST -H "$json" -d '{"email":"anna@example.com","password":"correct horse battery"}' $b/sign-up)" = 201 ]; check "an account is opened" $?
cookie=$(curl -s -D - -o /dev/null -X POST -H "$json" -d '{"email":"anna@example.com","password":"correct horse battery"}' $b/sign-in | grep -i '^set-cookie:' | sed 's/^[^:]*: *//; s/;.*//' | tr -d '\r')
case "$cookie" in __Host-sid=*) r=0 ;; *) r=1 ;; esac; check "signing in sets a sealed session cookie" $r
[ "$(get -X POST -H "$json" -d '{"email":"anna@example.com","password":"wrong wrong wrong"}' $b/sign-in)" = 401 ]; check "a wrong password is refused" $?
[ "$(get -X POST -H "$json" -H "cookie: $cookie" -d '{"item":"pen","qty":2}' $b/orders)" = 201 ]; check "the cookie signs an order in" $?
[ "$(get -X POST -H "$json" -H "cookie: $cookie" -H 'origin: https://evil.example' -d '{"item":"pen","qty":2}' $b/orders)" = 403 ]; check "the same request from another site is refused (CSRF)" $?
[ "$(get -H "cookie: $cookie" $b/admin/orders)" = 403 ]; check "the admin route refuses a user without the role" $?
curl -s -D "$tmp/head" -o "$tmp/body" $b/ && grep -q '<h1>Shop</h1>' "$tmp/body" && grep -qi "^content-security-policy: default-src 'self'" "$tmp/head"; check "the storefront page is served with its page policy" $?
curl -s --compressed -H 'accept-encoding: gzip' -D "$tmp/head" -o "$tmp/body" $b/docs/openapi.json && grep -qi '^content-encoding: gzip' "$tmp/head" && grep -q '/admin/orders' "$tmp/body"; check "a long answer is sent compressed" $?
lengths() { grep -i '^content-\(length\|encoding\):' | tr -d '\r' | sort; }
h=$(curl -s -I $b/assets/site.css | lengths); g=$(curl -s -D - -o /dev/null $b/assets/site.css | lengths)
[ "$(echo "$h" | grep -ci '^content-length:')" = 1 ] && [ "$h" = "$g" ]; check "a HEAD answer for a file has GET's one content-length" $?
h=$(curl -s -I -H 'accept-encoding: gzip' $b/docs/openapi.json | lengths); g=$(curl -s -D - -o /dev/null -H 'accept-encoding: gzip' $b/docs/openapi.json | lengths)
echo "$h" | grep -qi '^content-encoding: gzip' && [ "$h" = "$g" ]; check "a HEAD answer is compressed as GET is, with its length" $?
tag=$(curl -s -D - -o /dev/null $b/assets/site.css | grep -i '^etag:' | sed 's/^[^:]*: *//' | tr -d '\r')
[ -n "$tag" ] && [ "$(get -H "if-none-match: $tag" $b/assets/site.css)" = 304 ]; check "a file the browser has is answered 304" $?
[ "$(get $b/assets/.env.example)" = 404 ] && [ "$(get --path-as-is "$b/assets/../kavach.toml")" != 200 ]; check "hidden files and paths outside the folder are not served" $?
printf '\211PNG\r\n\032\n\000\000\000\rIHDR' >"$tmp/cat.png"
printf '<svg onload=alert(1)>' >"$tmp/cat.svg"
[ "$(get -H "cookie: $cookie" -F "photo=@$wtmp/cat.png" $b/photos)" = 201 ] && [ "$(ls "$tmp/uploads" | wc -l)" -eq 1 ] && ! ls "$tmp/uploads" | grep -q cat; check "a photo is saved under a random name" $?
[ "$(get -H "cookie: $cookie" -F "photo=@$wtmp/cat.svg;filename=cat.png;type=image/png" $b/photos)" = 415 ]; check "a script dressed as an image is refused" $?
[ "$(get -F "photo=@$wtmp/cat.png" $b/photos)" = 401 ]; check "uploads need sign-in" $?

echo "== 06-orders-pg"
if [ -z "$RATH_PG_ADDRESS" ] || [ -z "$RATH_PG_PASSWORD" ]; then
    echo "  skip  set RATH_PG_ADDRESS and RATH_PG_PASSWORD: a PostgreSQL 13+ without TLS, user and database \"shop\""
else
    export DATABASE_ADDRESS=$RATH_PG_ADDRESS DATABASE_PASSWORD=$RATH_PG_PASSWORD DATABASE_TLS=false
    build 06-orders-pg; start 06-orders-pg 18106; start 06-orders-pg 18116
    b=http://127.0.0.1:18106
    anna='authorization: Bearer demo-anna'
    [ "$(get $b/ready)" = 200 ]; check "the database answers the readiness probe" $?
    [ "$(get -H "$anna" -H 'content-type: application/json' -d '{"item":"pen","qty":2}' $b/orders)" = 201 ]; check "an order is saved in PostgreSQL" $?
    id=$(sed 's/.*"id":"\([^"]*\)".*/\1/' "$tmp/body")
    [ "$(get -H 'authorization: Bearer demo-liam' $b/orders/$id)" = 404 ] && [ "$(get -H 'authorization: Bearer demo-liam' $b/orders)" = 200 ] && ! grep -q "$id" "$tmp/body"; check "another user can't see it" $?
    n=0; while [ "$(get -H "$anna" $b/orders/$id/receipt)" != 200 ] && [ $n -lt 50 ]; do sleep 0.1; n=$((n+1)); done
    grep -q "\"order_id\":\"$id\"" "$tmp/body" && [ "$(get -H 'authorization: Bearer demo-liam' $b/orders/$id/receipt)" = 404 ]; check "a background job sends the order's receipt, which only its owner sees" $?
    ops='authorization: Bearer demo-ops'
    [ "$(get -H "$ops" $b/jobs/buried)" = 200 ] && grep -q '^\[' "$tmp/body" && [ "$(get -H "$anna" $b/jobs/buried)" = 403 ] && [ "$(get -X POST -H "$ops" $b/jobs/no-such-job/revive)" = 404 ] && [ "$(get -X POST -H "$anna" $b/jobs/no-such-job/revive)" = 403 ]; check "only an operator lists buried jobs and revives one" $?
    [ "$(get -X DELETE -H "$anna" $b/orders/$id)" = 200 ] && [ "$(get -X DELETE -H "$anna" $b/orders/$id)" = 409 ]; check "an order is cancelled once" $?
    [ "$(get -H "$anna" -H 'content-type: application/json' -d "{\"item\":\"x'); drop table orders; --\",\"qty\":1}" $b/orders)" = 201 ] && [ "$(get -H "$anna" "$b/orders?status=Placed")" = 200 ] && grep -q 'drop table orders' "$tmp/body"; check "SQL in the input stays data" $?
    curl -sN -m 5 -H "$anna" http://127.0.0.1:18116/orders/events >"$tmp/changes" &
    watcher=$!
    sleep 1
    get -H "$anna" -H 'content-type: application/json' -d '{"item":"lamp","qty":1}' $b/orders >/dev/null; mine=$(sed 's/.*"id":"\([^"]*\)".*/\1/' "$tmp/body")
    get -H 'authorization: Bearer demo-liam' -H 'content-type: application/json' -d '{"item":"cup","qty":1}' $b/orders >/dev/null; theirs=$(sed 's/.*"id":"\([^"]*\)".*/\1/' "$tmp/body")
    wait $watcher
    grep -q "\"id\":\"$mine\".*\"status\":\"Placed\"" "$tmp/changes" && ! grep -q "$theirs" "$tmp/changes"; check "an order placed on one instance reaches its owner's stream on another" $?
fi

echo "== 07-notes-sqlite"
if [ -z "$RATH_SQLITE_LIB" ]; then
    echo "  skip  set RATH_SQLITE_LIB to the folder with SQLite's library (sqlite3.lib on Windows, libsqlite3.so elsewhere)"
else
    export LIB="$RATH_SQLITE_LIB;$LIB" LIBRARY_PATH="$RATH_SQLITE_LIB:$LIBRARY_PATH" DATABASE_PATH="$wtmp/notes.db"
    build 07-notes-sqlite; start 07-notes-sqlite 18107
    b=http://127.0.0.1:18107
    anna='authorization: Bearer demo-anna'; liam='authorization: Bearer demo-liam'; json='content-type: application/json'
    [ "$(get -H "$anna" -H "$json" -d '{"body":"one"}' $b/notes)" = 201 ] && grep -q '"done":false' "$tmp/body"; check "a note is saved in SQLite" $?
    id=$(sed 's/.*"id":\([0-9]*\).*/\1/' "$tmp/body")
    get -H "$anna" -H "$json" -d '{"body":"two"}' $b/notes >/dev/null; get -H "$anna" -H "$json" -d '{"body":"three"}' $b/notes >/dev/null
    [ "$(get -H "$anna" "$b/notes?limit=2")" = 200 ] && grep -q '"body":"three".*"body":"two"' "$tmp/body"; check "a page holds the newest notes" $?
    cursor=$(sed -n 's/.*"next":"\([^"]*\)".*/\1/p' "$tmp/body")
    [ -n "$cursor" ] && [ "$(get -H "$anna" "$b/notes?limit=2&cursor=$cursor")" = 200 ] && grep -q '"body":"one"' "$tmp/body" && ! grep -q '"next":"' "$tmp/body"; check "its cursor leads to the last page" $?
    [ "$(get -H "$anna" "$b/notes?cursor=forged")" = 400 ] && [ "$(get -H "$liam" "$b/notes?cursor=$cursor")" = 200 ] && ! grep -q '"body":"one"' "$tmp/body"; check "a forged cursor is refused, and another user's reaches only their notes" $?
    [ "$(get -H "$liam" $b/notes/$id)" = 404 ] && [ "$(get -X DELETE -H "$liam" $b/notes/$id)" = 404 ]; check "another user can't see or remove it" $?
    [ "$(get -X PATCH -H "$anna" -H "$json" -d '{"done":true}' $b/notes/$id)" = 200 ] && grep -q '"body":"one","done":true' "$tmp/body" && [ "$(get -X PATCH -H "$anna" -H "$json" -d '{"body":""}' $b/notes/$id)" = 422 ]; check "a change keeps the fields not sent; an empty body is refused" $?
    [ "$(get -H "$anna" -H "$json" -d "{\"body\":\"x'); drop table notes; --\"}" $b/notes)" = 201 ] && [ "$(get -H "$anna" $b/notes)" = 200 ] && grep -q 'drop table notes' "$tmp/body"; check "SQL in the input stays data" $?
    start 07-notes-sqlite 18117
    [ "$(get -H "$anna" http://127.0.0.1:18117/notes/$id)" = 200 ] && grep -q '"done":true' "$tmp/body"; check "the notes are in the file: another process reads them" $?
    [ "$(get -X DELETE -H "$anna" $b/notes/$id)" = 200 ] && [ "$(get -X DELETE -H "$anna" $b/notes/$id)" = 404 ]; check "a note is removed once" $?
fi

echo "== 08-orders-mesh"
if [ -z "$RATH_PG_ADDRESS" ] || [ -z "$RATH_PG_PASSWORD" ]; then
    echo "  skip  set RATH_PG_ADDRESS and RATH_PG_PASSWORD, as for 06"
else
    export DATABASE_ADDRESS=$RATH_PG_ADDRESS DATABASE_PASSWORD=$RATH_PG_PASSWORD DATABASE_TLS=false
    build 08-orders-mesh
    mesh="$tmp/08-orders-mesh"
    # A certificate authority, and a certificate for each service naming it.
    (cd "$tmp" && export MSYS_NO_PATHCONV=1 &&
     openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -nodes -keyout ca.key -out ca.pem -days 1 -subj "/CN=Mesh test CA" &&
     for n in gateway orders stock payments; do
         printf 'subjectAltName=DNS:%s,IP:127.0.0.1\nextendedKeyUsage=serverAuth,clientAuth\n' $n >$n.ext &&
         openssl req -newkey ec -pkeyopt ec_paramgen_curve:P-256 -nodes -keyout $n.key -out $n.csr -subj "/CN=$n" &&
         openssl x509 -req -in $n.csr -CA ca.pem -CAkey ca.key -CAcreateserial -out $n.pem -days 1 -extfile $n.ext || exit 1
     done) >"$tmp/certs.log" 2>&1 || { cat "$tmp/certs.log"; exit 1; }
    eval "$(ROLE=keys "$mesh")"
    export CA_FILE="$wtmp/ca.pem" GATEWAY_ADDRESS=127.0.0.1:18108 ORDERS_ADDRESS=127.0.0.1:18118 STOCK_ADDRESS=127.0.0.1:18128 PAYMENTS_ADDRESS=127.0.0.1:18138
    ROLE=setup "$mesh" >"$tmp/setup.log" 2>&1 || { cat "$tmp/setup.log"; exit 1; }
    port_of() { case $1 in gateway) echo 18108;; orders) echo 18118;; stock) echo 18128;; payments) echo 18138;; esac; }
    up() { # role: started, its pid in pid_<role>
        case $1 in
            gateway) seed=$GATEWAY_SEED; caller="";;
            orders) seed=$ORDERS_SEED; caller=$GATEWAY_PUBLIC;;
            *) seed=""; caller=$ORDERS_PUBLIC;;
        esac
        ROLE=$1 PORT=$(port_of $1) CERT_FILE="$wtmp/$1.pem" KEY_FILE="$wtmp/$1.key" SIGNING_SEED=$seed CALLER_KEY=$caller "$mesh" >>"$tmp/$1.log" 2>&1 &
        eval "pid_$1=$!"
        pids="$pids $!"
        i=0
        # Up once its port takes connections: curl can't show these services
        # a client certificate, so it fails after connecting, not with 7.
        while curl -sk -o /dev/null -m 2 "https://127.0.0.1:$(port_of $1)/"; [ $? -eq 7 ]; do
            i=$((i + 1)); [ $i -gt 100 ] && { echo "$1 didn't start"; cat "$tmp/$1.log"; exit 1; }
            sleep 0.1
        done
        # The new process answers, not one left from before.
        eval "kill -0 \$pid_$1" 2>/dev/null || { echo "$1 stopped after starting"; cat "$tmp/$1.log"; exit 1; }
    }
    # Killed at once, as a crash: a plain kill lets the server finish
    # what it is answering (Kavach drains on SIGTERM).
    down() {
        eval "kill -9 \$pid_$1"; eval "wait \$pid_$1" 2>/dev/null
        eval "kill -0 \$pid_$1" 2>/dev/null && { echo "$1 is still running"; exit 1; }
    }
    for r in stock payments orders gateway; do up $r; done
    b=http://127.0.0.1:18108
    anna='authorization: Bearer demo-anna'; json='content-type: application/json'
    get -H "$anna" -H "$json" -d '{"key":"by-hand-0001","item":"pen","qty":2}' $b/orders >/dev/null; first=$(cat "$tmp/body")
    [ "$(get -H "$anna" -H "$json" -d '{"key":"by-hand-0001","item":"pen","qty":2}' $b/orders)" = 201 ] && grep -q '"state":"confirmed"' "$tmp/body" && [ "$(cat "$tmp/body")" = "$first" ]; check "an order goes through every service, and its key places it once" $?
    [ "$(get -H "$anna" $b/orders/1)" = 200 ] && [ "$(get -H 'authorization: Bearer demo-liam' $b/orders/1)" = 404 ]; check "its owner sees it, another user can't" $?
    [ "$(get -H "$anna" -H "$json" -d '{"key":"by-hand-0001","item":"pen","qty":3}' $b/orders)" = 422 ]; check "its key with another order is refused" $?
    # Stock takes calls only from orders: a forged token (signed with the
    # gateway's key in orders' name), and orders' own key used without
    # orders' certificate, are both refused.
    forged=$(ROLE=intrude CERT_FILE="$wtmp/gateway.pem" KEY_FILE="$wtmp/gateway.key" SIGNING_SEED=$GATEWAY_SEED "$mesh" 2>&1)
    stolen=$(ROLE=intrude CERT_FILE="$wtmp/gateway.pem" KEY_FILE="$wtmp/gateway.key" SIGNING_SEED=$ORDERS_SEED "$mesh" 2>&1)
    [ "$forged $stolen" = "refused 401 refused 403" ]; refused=$?
    check "a service refuses a caller it doesn't take" $refused; [ $refused -eq 0 ] || echo "        $forged, $stolen"
    # Orders placed from 8 tasks, each sent again with its key until it goes
    # through, while each process is killed and started again; the load
    # stops 2 seconds after the last is back (the stop file), however long
    # the restarts took.
    ROLE=load RUN=r1 LOAD_TASKS=8 LOAD_MS=600000 STOP_FILE="$wtmp/stop" "$mesh" >"$tmp/load.log" 2>&1 &
    load=$!
    for r in stock payments orders gateway; do sleep 2; down $r; sleep 0.3; up $r; done
    # Still running after the last kill: every kill happened under load.
    kill -0 $load 2>/dev/null; under=$?
    sleep 2; : >"$tmp/stop"
    wait $load; [ $? -eq 0 ] && [ $under -eq 0 ]; check "under load, each process killed in turn: no order lost" $?
    sed 's/^/        /' "$tmp/load.log"
    n=$(sed -n 's/^placed \([0-9]*\) orders.*/\1/p' "$tmp/load.log"); n=$((${n:-0} + 1))
    counts=$(ROLE=verify "$mesh" 2>&1)
    [ "$counts" = "orders $n confirmed $n reservations $n charges $n" ]; same=$?
    check "every order once, confirmed, with one reservation and one charge" $same; [ $same -eq 0 ] || echo "        $counts"
    started=$(cat "$tmp/stock.log" "$tmp/payments.log" "$tmp/orders.log" | grep -c "migrations applied")
    # down and up stop the script if a process outlived its kill or the
    # new one didn't run; each service also says it started, twice.
    [ "$started" -eq 6 ]; check "each process was killed and started again" $?
fi

[ "$fail" -eq 0 ] && echo "check-examples: all good"
exit "$fail"
