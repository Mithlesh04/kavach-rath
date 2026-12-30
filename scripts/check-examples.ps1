# Builds every example as a native executable, runs it, and checks its
# real answers over HTTP, WebSocket and server-sent events. Stops only the
# processes it started. Needs a Kavach compiler and runtime built from one
# commit (set KAVACH to the compiler), curl, and Node 22+ for the socket.
# Usage: $env:KAVACH = "C:\path\to\kavach.exe"; powershell -File scripts/check-examples.ps1
# With $env:RATH_PG_ADDRESS (host:port) and $env:RATH_PG_PASSWORD set, 06 runs too;
# with $env:RATH_SQLITE_LIB (the folder with SQLite's library), 07.
# 08 needs the PostgreSQL settings too, and openssl (Git for Windows has one).
# Twin: scripts/check-examples.sh (keep both in sync).
$kavach = if ($env:KAVACH) { $env:KAVACH } else { "kavach" }
$root = Split-Path -Parent $PSScriptRoot
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("rath-examples-" + [guid]::NewGuid())
New-Item -ItemType Directory -Force $tmp | Out-Null
$script:procs = @()
$script:fail = $false

function Check($name, $ok) {
    if ($ok) { Write-Output "  ok    $name" } else { Write-Output "  FAIL  $name"; $script:fail = $true }
}
function Build($ex) {
    Push-Location (Join-Path $root "examples/$ex")
    & $kavach build src/main.kav -o (Join-Path $tmp "$ex.exe") *> (Join-Path $tmp "$ex.build.log")
    $code = $LASTEXITCODE
    Pop-Location
    if ($code -ne 0) { Get-Content (Join-Path $tmp "$ex.build.log"); throw "build of $ex failed" }
}
function Start-Example($ex, $port) {
    $env:PORT = "$port"
    $p = Start-Process -FilePath (Join-Path $tmp "$ex.exe") -PassThru -NoNewWindow -RedirectStandardOutput (Join-Path $tmp "$ex-$port.log") -RedirectStandardError (Join-Path $tmp "$ex-$port.err")
    $script:procs += $p
    for ($i = 0; $i -lt 60; $i++) {
        curl.exe -s -o NUL "http://127.0.0.1:$port/"
        if ($LASTEXITCODE -eq 0) { return }
        Start-Sleep -Milliseconds 250
    }
    throw "$ex did not start"
}
function Get-Status([string[]]$curlArgs) {
    $body = Join-Path $tmp "body"
    $code = curl.exe -s -o $body -w "%{http_code}" @curlArgs
    return @{ Code = $code; Body = (Get-Content -Raw $body -ErrorAction SilentlyContinue) }
}

try {
    Write-Output "== 01-hello"
    Build "01-hello"; Start-Example "01-hello" 18101
    $b = "http://127.0.0.1:18101"
    $r = Get-Status @("$b/greet/anna"); Check "a typed route answers" ($r.Code -eq "200" -and $r.Body -match '"hello, anna"')
    $r = Get-Status @("--path-as-is", "$b/greet/%2e%2e"); Check "a path trick is refused" ($r.Code -eq "400")
    $r = Get-Status @("-X", "POST", "$b/"); Check "a wrong method is 405" ($r.Code -eq "405")
    $r = Get-Status @("$b/docs/openapi.json"); Check "the OpenAPI document describes the routes" ($r.Code -eq "200" -and $r.Body -match '/greet/\{name\}')
    $h = curl.exe -s -D - -o NUL "$b/"; Check "answers carry the safety headers" (($h -join "`n") -match '(?im)^x-content-type-options: nosniff')

    Write-Output "== 02-orders"
    Build "02-orders"; Start-Example "02-orders" 18102
    $b = "http://127.0.0.1:18102"
    $order = Join-Path $tmp "order.json"; Set-Content -NoNewline -Encoding ascii $order '{"item":"pen","qty":2}'
    $zero = Join-Path $tmp "zero.json"; Set-Content -NoNewline -Encoding ascii $zero '{"item":"pen","qty":0}'
    $r = Get-Status @("-X", "POST", "-H", "content-type: application/json", "--data-binary", "@$order", "$b/orders"); Check "sign-in is required" ($r.Code -eq "401")
    $r = Get-Status @("-X", "POST", "-H", "authorization: Bearer demo-anna", "-H", "content-type: application/json", "--data-binary", "@$order", "$b/orders"); Check "a signed-in order is placed" ($r.Code -eq "201")
    $r = Get-Status @("-X", "POST", "-H", "authorization: Bearer demo-anna", "-H", "content-type: application/json", "--data-binary", "@$zero", "$b/orders"); Check "an invariant refuses bad input" ($r.Code -eq "422")
    $r = Get-Status @("-H", "authorization: Bearer demo-liam", "$b/orders"); Check "another user sees none of them" ($r.Code -eq "200" -and $r.Body -eq "[]")
    $h = curl.exe -s -D - -o NUL -X OPTIONS -H "origin: https://evil.example" -H "access-control-request-method: POST" "$b/orders"
    Check "a hostile site's preflight is refused" (-not (($h -join "`n") -match '(?im)^access-control-allow-origin'))

    Write-Output "== 03-services"
    Build "03-services"
    $env:PORT = "18103"
    & (Join-Path $tmp "03-services.exe") *> (Join-Path $tmp "03.log")
    Check "a typed call between two services" ((Get-Content -Raw (Join-Path $tmp "03.log")) -match '(?m)^placed ')

    Write-Output "== 04-chat"
    Build "04-chat"; Start-Example "04-chat" 18104
    $feedFile = Join-Path $tmp "feed"
    # The feed is read for 8 seconds: long enough for the chat below to be
    # heard in it on a busy machine.
    $reader = Start-Process -FilePath curl.exe -ArgumentList @("-s", "-N", "--max-time", "8", "-o", $feedFile, "http://127.0.0.1:18104/feed") -PassThru -NoNewWindow
    Start-Sleep -Seconds 1
    $js = 'const u = "ws://127.0.0.1:18104/chat"; const say = (ws, t) => ws.send(JSON.stringify({ Say: { text: t } })); const a = new WebSocket(u); a.onopen = () => say(a, "a-in"); a.onmessage = (m) => {   if (m.data.includes("a-in")) {     const b = new WebSocket(u);     b.onopen = () => say(b, "b-in");     b.onmessage = (n) => {       if (n.data.includes("b-in")) say(a, "hi");       if (n.data.includes(":\"hi\"")) { console.log(n.data); process.exitCode = n.data.includes("Heard") ? 0 : 1; clearTimeout(limit); a.close(); b.close(); setTimeout(() => process.exit(), 1000).unref(); }     };   } }; a.onerror = () => process.exit(1); const limit = setTimeout(() => process.exit(1), 3000);'
    # A file, not `node -e`: Windows PowerShell 5.1 strips the quotes of arguments to programs.
    $wsjs = Join-Path $tmp "ws.mjs"
    Set-Content -Encoding ascii $wsjs $js
    node $wsjs | Out-Null
    Check "what one chat client says reaches another (a room), typed" ($LASTEXITCODE -eq 0)
    $reader.WaitForExit()
    $feed = Get-Content -Raw $feedFile -ErrorAction SilentlyContinue
    Check "server-sent events arrive typed" (($feed -match 'event: Hello') -and ($feed -match 'event: Tick'))
    Check "what the chat says reaches the feed (a room)" ($feed -match 'event: Said')

    Write-Output "== 05-shop"
    Build "05-shop"
    $env:SESSION_KEY = "AAECAwQFBgcICQoLDA0ODxAREhMUFRYXGBkaGxwdHh8="
    $env:PORT = "18105"
    $env:PUBLIC_DIR = Join-Path $root "examples/05-shop/public"
    $uploads = Join-Path $tmp "uploads"
    $env:UPLOAD_DIR = $uploads
    $p = Start-Process -FilePath (Join-Path $tmp "05-shop.exe") -PassThru -NoNewWindow -RedirectStandardOutput (Join-Path $tmp "05.log") -RedirectStandardError (Join-Path $tmp "05.err")
    $script:procs += $p
    for ($i = 0; $i -lt 60; $i++) { curl.exe -s -o NUL "http://127.0.0.1:18105/health"; if ($LASTEXITCODE -eq 0) { break }; Start-Sleep -Milliseconds 250 }
    $b = "http://127.0.0.1:18105"
    $who = Join-Path $tmp "who.json"; Set-Content -NoNewline -Encoding ascii $who '{"email":"anna@example.com","password":"correct horse battery"}'
    $bad = Join-Path $tmp "bad.json"; Set-Content -NoNewline -Encoding ascii $bad '{"email":"anna@example.com","password":"wrong wrong wrong"}'
    $pen = Join-Path $tmp "pen.json"; Set-Content -NoNewline -Encoding ascii $pen '{"item":"pen","qty":2}'
    $json = "content-type: application/json"
    $r = Get-Status @("-X", "POST", "-H", $json, "--data-binary", "@$who", "$b/sign-up"); Check "an account is opened" ($r.Code -eq "201")
    $h = curl.exe -s -D - -o NUL -X POST -H $json --data-binary "@$who" "$b/sign-in"
    $line = ($h | Where-Object { $_ -match '(?i)^set-cookie:' } | Select-Object -First 1)
    $cookie = if ($line) { (($line -replace '(?i)^set-cookie:\s*', '') -split ';')[0].Trim() } else { "" }
    Check "signing in sets a sealed session cookie" ($cookie.StartsWith("__Host-sid="))
    $r = Get-Status @("-X", "POST", "-H", $json, "--data-binary", "@$bad", "$b/sign-in"); Check "a wrong password is refused" ($r.Code -eq "401")
    $r = Get-Status @("-X", "POST", "-H", $json, "-H", "cookie: $cookie", "--data-binary", "@$pen", "$b/orders"); Check "the cookie signs an order in" ($r.Code -eq "201")
    $r = Get-Status @("-X", "POST", "-H", $json, "-H", "cookie: $cookie", "-H", "origin: https://evil.example", "--data-binary", "@$pen", "$b/orders"); Check "the same request from another site is refused (CSRF)" ($r.Code -eq "403")
    $r = Get-Status @("-H", "cookie: $cookie", "$b/admin/orders"); Check "the admin route refuses a user without the role" ($r.Code -eq "403")
    $head = (curl.exe -s -D - -o (Join-Path $tmp "page") "$b/") -join "`n"
    $page = Get-Content -Raw (Join-Path $tmp "page") -ErrorAction SilentlyContinue
    Check "the storefront page is served with its page policy" (($page -match '<h1>Shop</h1>') -and ($head -match "(?im)^content-security-policy: default-src 'self'"))
    $head = (curl.exe -s --compressed -H "accept-encoding: gzip" -D - -o (Join-Path $tmp "doc") "$b/docs/openapi.json") -join "`n"
    $doc = Get-Content -Raw (Join-Path $tmp "doc") -ErrorAction SilentlyContinue
    Check "a long answer is sent compressed" (($head -match "(?im)^content-encoding: gzip") -and ($doc -match '/admin/orders'))
    function Get-Lengths($lines) { (@($lines | Where-Object { $_ -match '^(?i)content-(length|encoding):' } | ForEach-Object { $_.Trim().ToLower() }) | Sort-Object) -join "`n" }
    $h = Get-Lengths (curl.exe -s -I "$b/assets/site.css"); $g = Get-Lengths (curl.exe -s -D - -o NUL "$b/assets/site.css")
    Check "a HEAD answer for a file has GET's one content-length" ((([regex]::Matches($h, '(?m)^content-length:')).Count -eq 1) -and ($h -eq $g))
    $h = Get-Lengths (curl.exe -s -I -H "accept-encoding: gzip" "$b/docs/openapi.json"); $g = Get-Lengths (curl.exe -s -D - -o NUL -H "accept-encoding: gzip" "$b/docs/openapi.json")
    Check "a HEAD answer is compressed as GET is, with its length" (($h -match '(?m)^content-encoding: gzip') -and ($h -eq $g))
    $tag = ((curl.exe -s -D - -o NUL "$b/assets/site.css") | Where-Object { $_ -match '^(?i)etag:' } | ForEach-Object { ($_ -split ':\s*', 2)[1].Trim() }) | Select-Object -First 1
    # From a file: Windows PowerShell 5.1 strips the tag's quotes from a program's arguments.
    $inm = Join-Path $tmp "inm.txt"; Set-Content -NoNewline -Encoding ascii $inm "if-none-match: $tag"
    $r = Get-Status @("-H", "@$inm", "$b/assets/site.css"); Check "a file the browser has is answered 304" ($tag -and $r.Code -eq "304")
    $hidden = Get-Status @("$b/assets/.env.example"); $above = Get-Status @("--path-as-is", "$b/assets/../kavach.toml")
    Check "hidden files and paths outside the folder are not served" (($hidden.Code -eq "404") -and ($above.Code -ne "200"))
    $png = Join-Path $tmp "cat.png"; [System.IO.File]::WriteAllBytes($png, [byte[]](137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82))
    $svg = Join-Path $tmp "cat.svg"; Set-Content -NoNewline -Encoding ascii $svg '<svg onload=alert(1)>'
    $r = Get-Status @("-H", "cookie: $cookie", "-F", "photo=@$png", "$b/photos")
    $names = @(Get-ChildItem $uploads -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    Check "a photo is saved under a random name" (($r.Code -eq "201") -and ($names.Count -eq 1) -and -not ($names[0] -match "cat"))
    $r = Get-Status @("-H", "cookie: $cookie", "-F", "photo=@$svg;filename=cat.png;type=image/png", "$b/photos"); Check "a script dressed as an image is refused" ($r.Code -eq "415")
    $r = Get-Status @("-F", "photo=@$png", "$b/photos"); Check "uploads need sign-in" ($r.Code -eq "401")
    Write-Output "== 06-orders-pg"
    if (-not $env:RATH_PG_ADDRESS -or -not $env:RATH_PG_PASSWORD) {
        Write-Output "  skip  set RATH_PG_ADDRESS and RATH_PG_PASSWORD: a PostgreSQL 13+ without TLS, user and database `"shop`""
    } else {
        $env:DATABASE_ADDRESS = $env:RATH_PG_ADDRESS; $env:DATABASE_PASSWORD = $env:RATH_PG_PASSWORD; $env:DATABASE_TLS = "false"
        Build "06-orders-pg"; Start-Example "06-orders-pg" 18106; Start-Example "06-orders-pg" 18116
        $b = "http://127.0.0.1:18106"
        $anna = "authorization: Bearer demo-anna"; $liam = "authorization: Bearer demo-liam"; $json = "content-type: application/json"
        $pen = Join-Path $tmp "pen6.json"; Set-Content -NoNewline -Encoding ascii $pen '{"item":"pen","qty":2}'
        $evil = Join-Path $tmp "evil.json"; Set-Content -NoNewline -Encoding ascii $evil '{"item":"x''); drop table orders; --","qty":1}'
        $r = Get-Status @("$b/ready"); Check "the database answers the readiness probe" ($r.Code -eq "200")
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$pen", "$b/orders"); Check "an order is saved in PostgreSQL" ($r.Code -eq "201")
        $id = if ($r.Body -match '"id":"([^"]*)"') { $Matches[1] } else { "" }
        $one = Get-Status @("-H", $liam, "$b/orders/$id"); $all = Get-Status @("-H", $liam, "$b/orders")
        Check "another user can't see it" (($one.Code -eq "404") -and ($all.Code -eq "200") -and -not ($all.Body -match $id))
        for ($n = 0; $n -lt 50; $n++) { $sent = Get-Status @("-H", $anna, "$b/orders/$id/receipt"); if ($sent.Code -eq "200") { break }; Start-Sleep -Milliseconds 100 }
        $other = Get-Status @("-H", $liam, "$b/orders/$id/receipt")
        Check "a background job sends the order's receipt, which only its owner sees" (($sent.Body -match "`"order_id`":`"$id`"") -and ($other.Code -eq "404"))
        $ops = "authorization: Bearer demo-ops"
        $list = Get-Status @("-H", $ops, "$b/jobs/buried"); $notOps = Get-Status @("-H", $anna, "$b/jobs/buried")
        $gone = Get-Status @("-X", "POST", "-H", $ops, "$b/jobs/no-such-job/revive"); $refused = Get-Status @("-X", "POST", "-H", $anna, "$b/jobs/no-such-job/revive")
        Check "only an operator lists buried jobs and revives one" (($list.Code -eq "200") -and ($list.Body -match '^\[') -and ($notOps.Code -eq "403") -and ($gone.Code -eq "404") -and ($refused.Code -eq "403"))
        $first = Get-Status @("-X", "DELETE", "-H", $anna, "$b/orders/$id"); $again = Get-Status @("-X", "DELETE", "-H", $anna, "$b/orders/$id")
        Check "an order is cancelled once" (($first.Code -eq "200") -and ($again.Code -eq "409"))
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$evil", "$b/orders"); $mine = Get-Status @("-H", $anna, "$b/orders?status=Placed")
        Check "SQL in the input stays data" (($r.Code -eq "201") -and ($mine.Body -match 'drop table orders'))
        $changes = Join-Path $tmp "changes"
        $watcher = Start-Process -FilePath curl.exe -ArgumentList "-sN", "-m", "5", "-H", "`"$anna`"", "http://127.0.0.1:18116/orders/events" -PassThru -NoNewWindow -RedirectStandardOutput $changes
        Start-Sleep -Seconds 1
        $lamp = Join-Path $tmp "lamp.json"; Set-Content -NoNewline -Encoding ascii $lamp '{"item":"lamp","qty":1}'
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$lamp", "$b/orders"); $mine = if ($r.Body -match '"id":"([^"]*)"') { $Matches[1] } else { "none" }
        $r = Get-Status @("-H", $liam, "-H", $json, "--data-binary", "@$lamp", "$b/orders"); $theirs = if ($r.Body -match '"id":"([^"]*)"') { $Matches[1] } else { "none" }
        $watcher.WaitForExit()
        $seen = Get-Content -Raw $changes -ErrorAction SilentlyContinue
        Check "an order placed on one instance reaches its owner's stream on another" (($seen -match "`"id`":`"$mine`".*`"status`":`"Placed`"") -and -not ($seen -match $theirs))
    }
    Write-Output "== 07-notes-sqlite"
    if (-not $env:RATH_SQLITE_LIB) {
        Write-Output "  skip  set RATH_SQLITE_LIB to the folder with SQLite's library (sqlite3.lib on Windows, libsqlite3.so elsewhere)"
    } else {
        $env:LIB = "$env:RATH_SQLITE_LIB;$env:LIB"; $env:LIBRARY_PATH = "$env:RATH_SQLITE_LIB" + [IO.Path]::PathSeparator + "$env:LIBRARY_PATH"; $env:DATABASE_PATH = Join-Path $tmp "notes.db"
        Build "07-notes-sqlite"; Start-Example "07-notes-sqlite" 18107
        $b = "http://127.0.0.1:18107"
        $anna = "authorization: Bearer demo-anna"; $liam = "authorization: Bearer demo-liam"; $json = "content-type: application/json"
        $note = { param($name, $text) $f = Join-Path $tmp "$name.json"; Set-Content -NoNewline -Encoding ascii $f $text; "@$f" }
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", (& $note "one" '{"body":"one"}'), "$b/notes"); Check "a note is saved in SQLite" (($r.Code -eq "201") -and ($r.Body -match '"done":false'))
        $id = if ($r.Body -match '"id":(\d+)') { $Matches[1] } else { "0" }
        Get-Status @("-H", $anna, "-H", $json, "--data-binary", (& $note "two" '{"body":"two"}'), "$b/notes") | Out-Null
        Get-Status @("-H", $anna, "-H", $json, "--data-binary", (& $note "three" '{"body":"three"}'), "$b/notes") | Out-Null
        $r = Get-Status @("-H", $anna, "$b/notes?limit=2"); Check "a page holds the newest notes" (($r.Code -eq "200") -and ($r.Body -match '"body":"three".*"body":"two"'))
        $cursor = if ($r.Body -match '"next":"([^"]*)"') { $Matches[1] } else { "" }
        $r = Get-Status @("-H", $anna, "$b/notes?limit=2&cursor=$cursor"); Check "its cursor leads to the last page" (($cursor -ne "") -and ($r.Code -eq "200") -and ($r.Body -match '"body":"one"') -and -not ($r.Body -match '"next":"'))
        $forged = Get-Status @("-H", $anna, "$b/notes?cursor=forged"); $theirs = Get-Status @("-H", $liam, "$b/notes?cursor=$cursor")
        Check "a forged cursor is refused, and another user's reaches only their notes" (($forged.Code -eq "400") -and ($theirs.Code -eq "200") -and -not ($theirs.Body -match '"body":"one"'))
        $one = Get-Status @("-H", $liam, "$b/notes/$id"); $gone = Get-Status @("-X", "DELETE", "-H", $liam, "$b/notes/$id")
        Check "another user can't see or remove it" (($one.Code -eq "404") -and ($gone.Code -eq "404"))
        $done = Get-Status @("-X", "PATCH", "-H", $anna, "-H", $json, "--data-binary", (& $note "done" '{"done":true}'), "$b/notes/$id")
        $empty = Get-Status @("-X", "PATCH", "-H", $anna, "-H", $json, "--data-binary", (& $note "empty" '{"body":""}'), "$b/notes/$id")
        Check "a change keeps the fields not sent; an empty body is refused" (($done.Code -eq "200") -and ($done.Body -match '"body":"one","done":true') -and ($empty.Code -eq "422"))
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", (& $note "evil7" '{"body":"x''); drop table notes; --"}'), "$b/notes"); $mine = Get-Status @("-H", $anna, "$b/notes")
        Check "SQL in the input stays data" (($r.Code -eq "201") -and ($mine.Body -match 'drop table notes'))
        Start-Example "07-notes-sqlite" 18117
        $r = Get-Status @("-H", $anna, "http://127.0.0.1:18117/notes/$id"); Check "the notes are in the file: another process reads them" (($r.Code -eq "200") -and ($r.Body -match '"done":true'))
        $first = Get-Status @("-X", "DELETE", "-H", $anna, "$b/notes/$id"); $again = Get-Status @("-X", "DELETE", "-H", $anna, "$b/notes/$id")
        Check "a note is removed once" (($first.Code -eq "200") -and ($again.Code -eq "404"))
    }
    Write-Output "== 08-orders-mesh"
    if (-not $env:RATH_PG_ADDRESS -or -not $env:RATH_PG_PASSWORD) {
        Write-Output "  skip  set RATH_PG_ADDRESS and RATH_PG_PASSWORD, as for 06"
    } else {
        $env:DATABASE_ADDRESS = $env:RATH_PG_ADDRESS; $env:DATABASE_PASSWORD = $env:RATH_PG_PASSWORD; $env:DATABASE_TLS = "false"
        Build "08-orders-mesh"
        $mesh = Join-Path $tmp "08-orders-mesh.exe"
        # A certificate authority, and a certificate for each service naming
        # it. Git for Windows' openssl, which has its config file, or else
        # one from the PATH (some, such as Anaconda's, can't make requests).
        $ssl = Join-Path (Split-Path (Split-Path (Get-Command git).Source)) "usr\bin\openssl.exe"
        if (-not (Test-Path $ssl)) { $ssl = (Get-Command openssl).Source }
        Push-Location $tmp
        & $ssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -nodes -keyout ca.key -out ca.pem -days 1 -subj "/CN=Mesh test CA" *> certs.log
        foreach ($n in "gateway", "orders", "stock", "payments") {
            Set-Content -Encoding ascii "$n.ext" "subjectAltName=DNS:$n,IP:127.0.0.1`nextendedKeyUsage=serverAuth,clientAuth"
            & $ssl req -newkey ec -pkeyopt ec_paramgen_curve:P-256 -nodes -keyout "$n.key" -out "$n.csr" -subj "/CN=$n" *>> certs.log
            & $ssl x509 -req -in "$n.csr" -CA ca.pem -CAkey ca.key -CAcreateserial -out "$n.pem" -days 1 -extfile "$n.ext" *>> certs.log
        }
        Pop-Location
        if (-not (Test-Path (Join-Path $tmp "payments.pem"))) { Get-Content (Join-Path $tmp "certs.log"); throw "the certificates weren't made" }
        $env:ROLE = "keys"; $k = @{}
        foreach ($line in (& $mesh)) { $i = $line.IndexOf("="); $k[$line.Substring(0, $i)] = $line.Substring($i + 1) }
        $env:CA_FILE = Join-Path $tmp "ca.pem"
        $env:GATEWAY_ADDRESS = "127.0.0.1:18108"; $env:ORDERS_ADDRESS = "127.0.0.1:18118"; $env:STOCK_ADDRESS = "127.0.0.1:18128"; $env:PAYMENTS_ADDRESS = "127.0.0.1:18138"
        $env:ROLE = "setup"; & $mesh *> (Join-Path $tmp "setup.log")
        if ($LASTEXITCODE -ne 0) { Get-Content (Join-Path $tmp "setup.log"); throw "setup failed" }
        $ports = @{ gateway = 18108; orders = 18118; stock = 18128; payments = 18138 }
        $running = @{}; $starts = @{}
        function Up($role) {
            $env:ROLE = $role; $env:PORT = "$($ports[$role])"
            $env:CERT_FILE = Join-Path $tmp "$role.pem"; $env:KEY_FILE = Join-Path $tmp "$role.key"
            $env:SIGNING_SEED = if ($role -eq "gateway") { $k["GATEWAY_SEED"] } elseif ($role -eq "orders") { $k["ORDERS_SEED"] } else { "" }
            $env:CALLER_KEY = if ($role -eq "orders") { $k["GATEWAY_PUBLIC"] } elseif ($role -eq "gateway") { "" } else { $k["ORDERS_PUBLIC"] }
            $starts[$role] = 1 + [int]$starts[$role]
            $log = Join-Path $tmp "$role-$($starts[$role]).log"
            $p = Start-Process -FilePath $mesh -PassThru -NoNewWindow -RedirectStandardOutput $log -RedirectStandardError "$log.err"
            # Held now, so that waiting for it to exit works later.
            $null = $p.Handle
            $script:procs += $p; $running[$role] = $p
            # Up once its port takes connections: curl can't show these
            # services a client certificate, so it fails after connecting.
            for ($i = 0; $i -lt 100; $i++) {
                curl.exe -sk -o NUL -m 2 "https://127.0.0.1:$($ports[$role])/"
                if ($LASTEXITCODE -ne 7) { break }
                Start-Sleep -Milliseconds 100
            }
            if ($i -ge 100) { throw "$role did not start" }
            # The new process answers, not one left from before.
            if ($p.HasExited) { Get-Content $log; throw "$role stopped after starting" }
        }
        function Down($role) {
            Stop-Process -Id $running[$role].Id -Force
            if (-not $running[$role].WaitForExit(5000) -and (Get-Process -Id $running[$role].Id -ErrorAction SilentlyContinue)) { throw "$role is still running" }
        }
        foreach ($r in "stock", "payments", "orders", "gateway") { Up $r }
        $b = "http://127.0.0.1:18108"
        $anna = "authorization: Bearer demo-anna"; $json = "content-type: application/json"
        $pen = Join-Path $tmp "pen8.json"; Set-Content -NoNewline -Encoding ascii $pen '{"key":"by-hand-0001","item":"pen","qty":2}'
        $first = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$pen", "$b/orders"); $again = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$pen", "$b/orders")
        Check "an order goes through every service, and its key places it once" (($again.Code -eq "201") -and ($again.Body -match '"state":"confirmed"') -and ($again.Body -eq $first.Body))
        $own = Get-Status @("-H", $anna, "$b/orders/1"); $r = Get-Status @("-H", "authorization: Bearer demo-liam", "$b/orders/1")
        Check "its owner sees it, another user can't" (($own.Code -eq "200") -and ($r.Code -eq "404"))
        $more = Join-Path $tmp "pen8-more.json"; Set-Content -NoNewline -Encoding ascii $more '{"key":"by-hand-0001","item":"pen","qty":3}'
        $r = Get-Status @("-H", $anna, "-H", $json, "--data-binary", "@$more", "$b/orders"); Check "its key with another order is refused" ($r.Code -eq "422")
        # Stock takes calls only from orders: a forged token (signed with the
        # gateway's key in orders' name), and orders' own key used without
        # orders' certificate, are both refused.
        $env:ROLE = "intrude"; $env:CERT_FILE = Join-Path $tmp "gateway.pem"; $env:KEY_FILE = Join-Path $tmp "gateway.key"
        $env:SIGNING_SEED = $k["GATEWAY_SEED"]; $forged = (& $mesh 2>&1) -join " "
        $env:SIGNING_SEED = $k["ORDERS_SEED"]; $stolen = (& $mesh 2>&1) -join " "
        Check "a service refuses a caller it doesn't take" ("$forged $stolen" -eq "refused 401 refused 403")
        if ("$forged $stolen" -ne "refused 401 refused 403") { Write-Output "        $forged, $stolen" }
        # Orders placed from 8 tasks, each sent again with its key until it
        # goes through, while each process is killed and started again; the
        # load stops 2 seconds after the last is back (the stop file),
        # however long the restarts took.
        $stop = Join-Path $tmp "stop"
        $env:ROLE = "load"; $env:RUN = "r1"; $env:LOAD_TASKS = "8"; $env:LOAD_MS = "600000"; $env:STOP_FILE = $stop
        $loadLog = Join-Path $tmp "load.log"
        $load = Start-Process -FilePath $mesh -PassThru -NoNewWindow -RedirectStandardOutput $loadLog -RedirectStandardError "$loadLog.err"
        $null = $load.Handle
        $script:procs += $load
        foreach ($r in "stock", "payments", "orders", "gateway") { Start-Sleep -Seconds 2; Down $r; Start-Sleep -Milliseconds 300; Up $r }
        # Still running after the last kill: every kill happened under load.
        $under = -not $load.HasExited
        Start-Sleep -Seconds 2; Set-Content -Encoding ascii $stop ""
        $load.WaitForExit()
        Check "under load, each process killed in turn: no order lost" (($load.ExitCode -eq 0) -and $under)
        $said = Get-Content -Raw $loadLog
        Write-Output "        $("$said".Trim())"
        $n = 1 + $(if ($said -match 'placed (\d+) orders') { [int]$Matches[1] } else { 0 })
        $env:ROLE = "verify"; $counts = (& $mesh) -join ""
        Check "every order once, confirmed, with one reservation and one charge" ($counts -eq "orders $n confirmed $n reservations $n charges $n")
        if ($counts -ne "orders $n confirmed $n reservations $n charges $n") { Write-Output "        $counts" }
        # Down and Up stop the script if a process outlived its kill or the
        # new one didn't run; each service also says it started, twice.
        $started = (Get-ChildItem $tmp -Filter "*-?.log" | Where-Object { $_.Name -match '^(stock|payments|orders)-' } | Select-String "migrations applied").Count
        Check "each process was killed and started again" ($started -eq 6)
    }
} finally {
    foreach ($p in $script:procs) { if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue } }
    # An open file (07's database) can't be removed: wait for each to exit.
    foreach ($p in $script:procs) { [void]$p.WaitForExit(5000) }
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
if (-not $script:fail) { Write-Output "check-examples: all good"; exit 0 } else { exit 1 }
