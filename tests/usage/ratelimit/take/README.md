# ratelimit.take

`take(limit: Limit, bucket: Bucket, now_ms: Int) -> Taken`: takes one token for a request at `now_ms`. It gives the bucket after, whether the request may go ahead, the whole tokens left, and when to come back. A client may make `burst` requests at once and gets `requests` more every `window_ms`. It `require`s a bucket between empty and full and `now_ms` from 0 to `latest`, and `ensure`s `allowed` exactly when `retry_after_ms` is 0 ([package README](../../../../packages/ratelimit/README.md), [guide 5](../../../../docs/guide/05-security.md#rate-limits)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-one-request](basic-one-request.kav) | basic | positive | allowed, 4 of 5 left |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | the limit as a literal, a variable, a call, `with` |
| [nest-remaining-in-text](nest-remaining-in-text.kav) | nest | positive | inside a template |
| [chain-take-after-take](chain-take-after-take.kav) | chain | positive | each bucket feeds the next take |
| [places-tasks-share-buckets](places-tasks-share-buckets.kav) | places | positive | four tasks, one `Shared` store, exactly the burst |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | the last token, an empty bucket, partly and fully refilled |
| [edges-burst.matrix.toml](edges-burst.matrix.toml) | edges | positive, matrix (full) | rate × burst × one under, at and past the burst × keys |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 4 rows | a bucket over full or below empty, a moment out of range |
| [misuse-negative-moment](misuse-negative-moment.kav) | misuse | negative | a known negative moment is refused while compiling |
| [misuse-taken-in-an-if](misuse-taken-in-an-if.kav) | misuse | negative | a `Taken` is not a `Bool` |
| n/a | fails | | pure, with no error type |
| [attack-flood-at-once](attack-flood-at-once.kav) | attack | positive | 1,000 requests at once: only the burst goes through |
| [recipes-answer-429](recipes-answer-429.kav) | recipes | positive | 429 with `retry-after` in whole seconds |
| [recipes-a-client-every-10-ms](recipes-a-client-every-10-ms.kav) | recipes | positive | the burst, then the rate, over 10 seconds |
