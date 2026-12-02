"""Week 1 - lists, dicts, sets, and slicing.

Fill in each function below. The tests in test_week01.py are the spec:
run `./check.sh` after each one you finish.

Rules for this week:
- Use a plain `for` loop first. No clever one-liners yet.
- Type the code yourself. Do not paste.
- When a test fails: read the traceback bottom-up, then the assertion line.

You already know: print(), for i in range(n), def x().
Everything else here is meant to feel slightly new.
"""

from __future__ import annotations


def count_words(text: str) -> dict[str, int]:
    """Return {word: count} for every word in `text`.

    - Words are separated by whitespace.
    - Compare case-insensitively and store the lowercase form.
    - Ignore punctuation around a word: "Python." counts as "python".
    - An empty or whitespace-only string returns {}.

    Hints: str.lower(), str.split(), str.strip(string.punctuation)
    (you'll need `import string` at the top of this file)
    """
    raise NotImplementedError("count_words")


def top_words(counts: dict[str, int], n: int) -> list[tuple[str, int]]:
    """Return the `n` most common (word, count) pairs, most common first.

    - Break ties alphabetically by word.
    - Asking for more pairs than exist returns them all.
    - n <= 0 returns [].

    Hint: sorted(key=...) can take a tuple. Sorting by (-count, word)
    gives you "highest count first, then alphabetical" in one pass.
    """
    raise NotImplementedError("top_words")


def unique_sorted(items: list[str]) -> list[str]:
    """Return the items with duplicates removed, sorted alphabetically.

    Hint: a set removes duplicates, but sets are unordered.
    """
    raise NotImplementedError("unique_sorted")


def chunk(items: list, size: int) -> list[list]:
    """Split `items` into consecutive lists of length `size`.

    The final chunk may be shorter:
        chunk([1, 2, 3, 4, 5], 2) -> [[1, 2], [3, 4], [5]]
        chunk([], 3)             -> []
    Raise ValueError if `size <= 0`.

    Hint: list slicing with a moving start index.
    """
    raise NotImplementedError("chunk")


def invert(mapping: dict[str, int]) -> dict[int, str]:
    """Swap keys and values: {"a": 1, "b": 2} -> {1: "a", 2: "b"}.

    If two keys share a value, the later one in iteration order wins.
    """
    raise NotImplementedError("invert")


def main() -> None:
    """STRETCH GOAL (not tested).

    Make this file runnable:
        python -m exercises.week01.week01

    Ask the user for a sentence with input(), then print the top 3 words
    using f-strings, one per line, like:
        the    3
        fox    2
    """
    raise NotImplementedError("main")


if __name__ == "__main__":
    main()
