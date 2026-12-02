# Python Journey - Automation & Scripting

Starting point: `print()`, `for i in range(n)`, `def x()`.
Pace: ~3–4 hrs/week → ~15 weeks to "solid intermediate".
Primary book: [Automate the Boring Stuff](https://automatetheboringstuff.com/) (free online).

## Setup (already done)

- Python 3.12, virtualenv at `.venv/`, `pytest` + `ruff` installed
- Config in `pyproject.toml`

```bash
source .venv/bin/activate     # optional; check.sh doesn't need it
./check.sh                    # ruff + all tests
.venv/bin/pytest exercises/week01 -k count_words   # one test
.venv/bin/python                             # REPL
```

## Daily loop

1. Open `exercises/weekNN/README.md`, read the session plan.
2. Write code in `weekNN.py` until `./check.sh` passes.
3. Add 3 lines to `notes/weekNN.md` — what clicked, what didn't, one traceback.
4. Commit.

**Rules:** type every example by hand · one primary resource per stage · every week ends with something runnable · stuck >15 min → ask, >45 min → move on.

## Roadmap

### Stage 1 — Core fluency (weeks 1–5)

| Week | Focus | Deliverable |
|---|---|---|
| 1 | lists, dicts, sets, slicing | `exercises/week01` green |
| 2 | functions: defaults, `*args`, scope | week 1 rewritten as 4 small functions |
| 3 | strings, f-strings, `csv`/`json` | read a CSV → print a table → dump JSON |
| 4 | errors, tracebacks, `with open()` | week 3 survives missing file / bad row / bad type |
| 5 | modules, `__main__`, `venv`, `pip` | split into `main.py` + `helpers.py` + `requirements.txt` |

**Gate:** the week-5 script runs in a fresh terminal with no tutorial open.

### Stage 2 — Idiomatic + tooling (weeks 6–9)

| Week | Focus | Deliverable |
|---|---|---|
| 6 | comprehensions, `enumerate`/`zip`, `sorted(key=)` | refactor week 5 — no manual `for` + `append` |
| 7 | classes (light), `dataclasses`, `__repr__` | a `Record` dataclass replacing your dicts |
| 8 | `pathlib`, generators, context managers | bulk-rename a folder of dummy files, safely |
| 9 | `pytest`, type hints, `ruff`, git | 5 tests + repo pushed to GitHub |

**Gate:** `./check.sh` green on your own project.

### Stage 3 — Automation toolkit (weeks 10–13)

| Week | Focus | Deliverable |
|---|---|---|
| 10 | `argparse`, `logging` | `python -m mytool --input ... --verbose` |
| 11 | `requests` + `json` | pull a public API, save + summarize |
| 12 | `re`, `datetime`, `subprocess` | parse messy logs into a dated report |
| 13 | `sqlite3` or `shutil`/`os` | cache API results, or a `--dry-run` file mover |

**Gate:** a tool you actually run for a real task.

### Stage 4 — Ship it (weeks 14–15)

One repo with a README, `pyproject.toml`, tests, `--help`, and sane failure handling.
**Gate:** someone else clones and runs it from the README alone.

## Layout

```
exercises/weekNN/   weekly tasks + tests (tests are the spec)
git-drills/         throwaway repos for Git practice (./setup.sh <drill>)
notes/              your journal + notes/git.md cheat sheet
.venv/              local environment (gitignored)
```
