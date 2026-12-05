# ship-fixture

The fixture repo for Ship's scripted live run, `scripts/live-run-ship.sh` in
Gharib89/skills. `main` stays at the `seed` tag: every run branches off it,
then closes its issue and PR and deletes its branch. Do not merge into `main`.

Source `calc.sh` to use the integer helpers: `add 2 3` prints `5`, and
`sub 5 3` prints `2` (`sub 3 5` prints `-2`). Run `./test.sh` to check them.
