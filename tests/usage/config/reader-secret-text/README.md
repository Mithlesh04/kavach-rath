# config.Reader.secret_text

`c.secret_text(name) -> secret String uses Env`: a secret setting (a password, a key, a token). From `from_env()` it is read with Kavach's `env`, so it is never revealed; from `from_map` it comes from the map. It is never part of a problem's text. A missing one is `is not set`, and an empty one `is set but empty` (most likely a variable nobody filled in). Store it in a `secret` field of the settings record. Documented in [readme config](../../../../packages/config/README.md), [guide 9](../../../../docs/guide/09-settings-and-data.md#settings) and Kavach spec 8.7.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-into-a-secret-field](basic-into-a-secret-field.kav) | basic | positive | kept in a `secret` field, which prints as `<secret>` |
| [forms-from-the-environment](forms-from-the-environment.kav) | forms | positive | read from the environment, it stays secret |
| [inputs-the-name-from-a-constant](inputs-the-name-from-a-constant.kav) | inputs | positive | the name from a module constant |
| [nest-inside-reveal](nest-inside-reveal.kav) | nest | positive | `reveal` of whether it is empty, the one way to show something made from it |
| n/a | chain | | anything made from a secret is secret: what follows it is shown with `reveal` (nest) |
| [places-in-main](places-in-main.kav) | places | positive | `main` reads the key at start |
| [places-in-a-test](places-in-a-test.kav) | places | positive | a test that says `uses Env`, as the package's tests do |
| [places-in-a-task](places-in-a-task.kav) | places | positive | read in a task that says only whether it is set |
| n/a | places | | a handler: settings are read once at start (guide 9) |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | set, set but empty, not set |
| [edges-empty-in-the-environment](edges-empty-in-the-environment.kav) | edges | positive | a variable set to nothing is `is set but empty` |
| [misuse-printed](misuse-printed.kav) | misuse | negative | a secret can't be printed |
| [misuse-in-an-interpolation](misuse-in-an-interpolation.kav) | misuse | negative | a secret can't go into a template |
| [misuse-a-plain-field](misuse-a-plain-field.kav) | misuse | negative | a field that isn't `secret` can't take one |
| [misuse-without-env](misuse-without-env.kav) | misuse | negative | it uses `Env`: a `pub fn` calling it says so |
| [attack-never-in-the-problems](attack-never-in-the-problems.kav) | attack | positive | with other settings wrong, `describe` never holds the secret |
| [attack-a-hostile-secret](attack-a-hostile-secret.kav) | attack | positive | a secret holding a line break and a fake log line is kept, never shown |
