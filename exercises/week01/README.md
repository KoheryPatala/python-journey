# Week 1 — lists, dicts, sets, slicing

**Goal:** get comfortable storing and reshaping data, not just printing.

## Sessions (~50 min each)

| # | Do this |
|---|---|
| 1 | Read the Python Tutorial, chapter 3, sections on **lists** and **dictionaries** only. Type every example by hand in the REPL. |
| 2 | `count_words` in `week01.py`. Run `./check.sh` until it passes. |
| 3 | `top_words` + `unique_sorted`. |
| 4 | `chunk` + `invert`. Then the stretch goal: `main()`. |

## Stuck?

- Run one test only: `.venv/bin/pytest exercises/week01 -k count_words`
- Open a REPL and poke at the data before writing code:
  `.venv/bin/python` → `"Hi there.".lower()` → `"Hi there.".split()`
- 15 minutes stuck → ask. 45 minutes on the same bug → write it down in `notes/week01.md` and move on.

## Deliberate breakage (do this in session 4)

Try each of these, then explain the traceback in one sentence:

1. `count_words(123)` — what type error, and on which line?
2. Remove `+ 1` style logic from `chunk` so `chunk([1, 2, 3], 2)` loops forever — cancel with `Ctrl+C`. What kind of error is that?
3. `d = {"a": 1}` then `d["b"]` — how is `KeyError` different from `IndexError`?

## Done when

- `./check.sh` is green.
- You can explain why `top_words` needs `sorted(...)` and not `max()`.
- You wrote 3 lines in `notes/week01.md`.
