# uploads.Kind

`Kind = Png | Jpeg | Gif | Webp | Pdf`: a kind of file, told by its first bytes ([src/lib.kav](../../../../packages/uploads/src/lib.kav)). [`sniff`](../sniff/README.md) gives it, [`Rules.kinds`](../rules/README.md) lists the ones a form may hold (every kind but `Pdf` by default), and [`extension`](../extension/README.md) names a saved file's ending.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-png](basic-a-png.kav) | basic | positive | a PNG's bytes are `Kind.Png` |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 5 rows | every variant, qualified and imported |
| [edges-every-kind-matched](edges-every-kind-matched.kav) | edges | positive | all five matched; the default rules' kinds |
| [misuse-match-misses-pdf](misuse-match-misses-pdf.kav) | misuse | negative | a `match` must cover every kind |
| [misuse-a-kind-as-text](misuse-a-kind-as-text.kav) | misuse | negative | text where a `Kind` goes |
| n/a | attack | | a kind is never taken from a client's word; [sniff](../sniff/README.md) and [save](../save/README.md) show it |
