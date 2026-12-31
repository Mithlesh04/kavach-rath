# ratelimit.refill

`refill(limit: Limit, bucket: Bucket, now_ms: Int) -> Bucket`: the bucket filled for the time since it was last filled, never past full. A limit gives `requests` tokens every `window_ms`, counted in thousandths. It `require`s a bucket between empty and full and `now_ms` from 0 to `latest`, and `ensure`s the result never has fewer tokens than before and never more than the burst ([src/lib.kav](../../../../packages/ratelimit/src/lib.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-two-tokens-back](basic-two-tokens-back.kav) | basic | positive | the contract's first example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | the bucket as a literal, a variable, a call, `with` |
| [chain-refill-then-take](chain-refill-then-take.kav) | chain | positive | refilled, then taken from |
| [nest-whole-tokens](nest-whole-tokens.kav) | nest | positive | inside a template |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | no time, a clock gone back, exactly full, already full, long after, at `latest` |
| [edges-past.cases.toml](edges-past.cases.toml) | edges | failure, 4 rows | a bucket over full or below empty, a moment out of range |
| [edges-a-slow-rate-asked-often](edges-a-slow-rate-asked-often.kav) | edges | positive | a part of a thousandth is kept for the next refill |
| [edges-the-clock-goes-back](edges-the-clock-goes-back.kav) | edges | positive | a moment before `at_ms` adds nothing and keeps `at_ms` |
| [misuse-negative-moment](misuse-negative-moment.kav) | misuse | negative | a known negative moment is refused while compiling |
| [misuse-arguments-swapped](misuse-arguments-swapped.kav) | misuse | negative | bucket and limit swapped |
| n/a | fails | | pure, with no error type |
| n/a | attack | | the limit is enforced by [take](../take/README.md) |

Rows use rates whose thousandths divide evenly: how a fraction of a thousandth is rounded is not documented (group README, Open questions).
