# rath.Ctx.added_headers

`ctx.added_headers() -> [Header]` gives the headers handlers added with [`set_header`](../ctx-set-header/README.md), in order. Rath adds them to the answer; a test that calls a handler with `rath.context` reads them here. Listed in [src/lib.kav](../../../../packages/rath/src/lib.kav) and the [rath README](../../../../packages/rath/README.md); calling handlers directly is in [guide 8](../../../../docs/guide/08-testing.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-two-in-order](basic-two-in-order.kav) | basic | positive | Two headers, in the order added |
| n/a | inputs | | It takes no argument; what `set_header` takes is in [ctx-set-header](../ctx-set-header/README.md) |
| [chain-names-joined](chain-names-joined.kav) | chain | positive | After a handler ran, mapped to names and joined |
| [edges-none-added](edges-none-added.kav) | edges | positive | None added: `[]` |
| [edges-empty-and-long-values](edges-empty-and-long-values.kav) | edges | positive | An empty value and a 2,000-character one, kept |
| [misuse-added-to-directly](misuse-added-to-directly.kav) | misuse | negative | Given a header, as if it added one |
| n/a | fails | | It can't fail |
| n/a | attack | | It enforces nothing |
