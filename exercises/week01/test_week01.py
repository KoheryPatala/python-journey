"""Tests for week 1. These are the spec - don't edit them.

Run everything:  ./check.sh
Run just week 1: .venv/bin/pytest exercises/week01
Run one test:    .venv/bin/pytest exercises/week01 -k top_words
"""

import pytest
from week01 import chunk, count_words, invert, top_words, unique_sorted

SENTENCE = "the quick brown fox jumps over the lazy dog the fox"


# --- count_words ---------------------------------------------------------


def test_count_words_counts_each_word():
    counts = count_words(SENTENCE)
    assert counts["the"] == 3
    assert counts["fox"] == 2
    assert counts["dog"] == 1


def test_count_words_is_case_insensitive():
    assert count_words("Python python PYTHON") == {"python": 3}


def test_count_words_ignores_surrounding_punctuation():
    assert count_words("Python. python! Is fun?") == {
        "python": 2,
        "is": 1,
        "fun": 1,
    }


def test_count_words_handles_empty_input():
    assert count_words("") == {}
    assert count_words("   ") == {}


# --- top_words -----------------------------------------------------------


def test_top_words_orders_by_count():
    assert top_words(count_words(SENTENCE), 2) == [("the", 3), ("fox", 2)]


def test_top_words_breaks_ties_alphabetically():
    counts = {"beta": 2, "alpha": 2, "gamma": 1}
    assert top_words(counts, 2) == [("alpha", 2), ("beta", 2)]


def test_top_words_handles_more_than_available():
    assert top_words({"a": 1}, 10) == [("a", 1)]


def test_top_words_zero_or_negative_returns_empty():
    counts = {"a": 1, "b": 2}
    assert top_words(counts, 0) == []
    assert top_words(counts, -3) == []


# --- unique_sorted -------------------------------------------------------


def test_unique_sorted_removes_duplicates_and_sorts():
    assert unique_sorted(["b", "a", "b", "c", "a"]) == ["a", "b", "c"]


def test_unique_sorted_handles_empty_list():
    assert unique_sorted([]) == []


# --- chunk ---------------------------------------------------------------


def test_chunk_splits_evenly():
    assert chunk([1, 2, 3, 4], 2) == [[1, 2], [3, 4]]


def test_chunk_keeps_short_final_chunk():
    assert chunk([1, 2, 3, 4, 5], 2) == [[1, 2], [3, 4], [5]]


def test_chunk_handles_empty_and_large_size():
    assert chunk([], 3) == []
    assert chunk([1, 2], 5) == [[1, 2]]


def test_chunk_rejects_non_positive_size():
    with pytest.raises(ValueError):
        chunk([1, 2], 0)


# --- invert --------------------------------------------------------------


def test_invert_swaps_keys_and_values():
    assert invert({"a": 1, "b": 2}) == {1: "a", 2: "b"}


def test_invert_later_key_wins_on_collision():
    assert invert({"a": 1, "b": 1}) == {1: "b"}
