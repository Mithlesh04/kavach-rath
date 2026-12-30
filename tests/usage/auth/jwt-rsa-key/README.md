# auth.jwt.rsa_key

`jwt.rsa_key(kid: String, alg: Algorithm, n: Bytes, e: Bytes) -> Key`: a key that checks RS256 or PS256 tokens, from its modulus `n` and public exponent `e` (big-endian, as a JWK's `n` and `e` decode). `require alg == Algorithm.RS256 or alg == Algorithm.PS256`, `require n.len() >= 256 and n.len() <= 1_024` (2048 to 8192 bits), `require e.len() >= 1 and e.len() <= 8`. RSA keys only check: identity providers sign with them. Documented in [the auth README](../../../../packages/auth/README.md#signed-tokens-authjwt) and [packages/auth/src/jwt.kav](../../../../packages/auth/src/jwt.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-from-modulus-and-exponent](basic-from-modulus-and-exponent.kav) | basic | positive | a 2048-bit key |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-from-a-jwk](inputs-from-a-jwk.kav) | inputs | positive | `n` and `e` decoded from a JWK; checks a real RS256 token |
| n/a | types | | takes `String`, `Algorithm`, `Bytes`; gives `Key` |
| [nest-the-exponent-length](nest-the-exponent-length.kav) | nest | positive | a field read from the call |
| n/a | chain | | covered by nest |
| n/a | places | | pure, no capability |
| [edges-sizes.cases.toml](edges-sizes.cases.toml) | edges | positive, 4 rows | the smallest and largest modulus and exponent |
| [edges-sizes-past.cases.toml](edges-sizes-past.cases.toml) | edges | failure, 4 rows | one byte past each limit: the `require` panics |
| [misuse-a-signing-algorithm](misuse-a-signing-algorithm.kav) | misuse | failure | EdDSA breaks the `require` |
| [misuse-exponent-left-out](misuse-exponent-left-out.kav) | misuse | negative | no exponent |
| n/a | fails | | never fails: wrong sizes break a `require` (edges) |
| n/a | attack | | a key too small to trust is refused by `jwk.read_set`, under `jwk-read-set` |
| n/a | recipes | | covered by `jwk.read_set` |
| n/a | stages | | its `require`s compare lengths, not parameters: always checked while running (kavach 7.7) |
