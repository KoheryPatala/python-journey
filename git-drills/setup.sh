#!/usr/bin/env bash
# Build a throwaway repo for one Git drill, then read git-drills/README.md.
#
# Usage:  ./setup.sh <drill>
#
#   staging    two edits in one file -> stage just one hunk
#   undo       committed + staged + unstaged + untracked -> unwind all four
#   pushed     a bad commit already pushed to a local "remote" -> revert it
#   conflict   two branches edit the same line -> merge and resolve
#   reflog     a branch with real work was deleted -> get it back
#   rebase     a messy feature branch behind main -> rebase and squash
#
# Every drill wipes and recreates /tmp/git-lab. DESTROYED each time, on purpose.
set -euo pipefail

DRILL="${1:-}"
LAB="/tmp/git-lab"
REMOTE="/tmp/git-lab-remote.git"

case "$DRILL" in
  staging|undo|pushed|conflict|reflog|rebase) ;;
  *)
    sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
    exit 1
    ;;
esac

rm -rf "$LAB" "$REMOTE"
mkdir -p "$LAB"
cd "$LAB"
git init -q -b main

commit() {
  git add -A
  git commit -q -m "$1"
}

write_app() {   # write_app <greet-line> <farewell-line>
  cat > app.py <<PY
"""Tiny app so drills have something real to break."""

VERSION = "0.1"

# --- greeting -------------------------------------------------------------
# Kept separate from farewell() so the two edits land in different diff hunks.


def greet(name):
    return $1


# --- farewell -------------------------------------------------------------
# Same idea here: enough distance that \`git add -p\` offers two hunks.


def farewell(name):
    return $2
PY
}

case "$DRILL" in
  staging)
    write_app '"Hello, " + name' '"Goodbye, " + name'
    commit "Add greeting helpers"
    # Two independent edits, deliberately left uncommitted.
    write_app 'f"Hello, {name}!"' '"Goodbye, " + name'
    sed -i 's/"Goodbye, " + name/f"Goodbye, {name}."/' app.py
    echo
    echo "Repo at $LAB. Two edits in app.py, both unstaged."
    echo "Goal: stage ONLY the greet() change, commit it, leave farewell() unstaged."
    ;;

  undo)
    cat > app.py <<'PY'
def add(a, b):
    return a + b
PY
    commit "Add add()"
    cat > app.py <<'PY'
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b
PY
    commit "wip: start subtract()"

    echo "staged change" >> app.py
    git add app.py
    echo "unstaged change" >> app.py
    echo "untracked idea" > ideas.txt
    echo
    echo "Repo at $LAB, four different states at once:"
    echo "  1 commit to undo   (HEAD: 'wip: start subtract()')"
    echo "  1 staged change    (tail of app.py is in the index)"
    echo "  1 unstaged change  (tail of app.py is in the working tree)"
    echo "  1 untracked file   (ideas.txt)"
    echo "Goal: undo the commit but keep its code, unstage app.py, keep the working"
    echo "      copy, then commit the real work with a proper message."
    ;;

  pushed)
    git init -q --bare "$REMOTE"
    git remote add origin "$REMOTE"
    write_app '"Hello, " + name' '"Goodbye, " + name'
    commit "Add greeting helpers"
    git push -q -u origin main
    cat > bug.py <<'PY'
def average(numbers):
    return sum(numbers) / len(numbers) + 1   # deliberate bug
PY
    commit "Add average()"
    git push -q
    echo
    echo "Repo at $LAB, remote at $REMOTE. 'Add average()' is already pushed."
    echo "Goal: undo that commit WITHOUT rewriting pushed history."
    echo "      (It is also genuinely buggy: the + 1 is wrong.)"
    ;;

  conflict)
    cat > config.py <<'PY'
SETTINGS = {
    "retries": 3,
    "timeout": 30,
}
PY
    commit "Add settings"
    git switch -q -c left
    sed -i 's/"retries": 3/"retries": 5/' config.py
    commit "Raise retries to 5"
    git switch -q main
    git switch -q -c right
    sed -i 's/"retries": 3/"retries": 10/' config.py
    commit "Raise retries to 10"
    git switch -q left
    echo
    echo "Repo at $LAB, on branch 'left'. Branch 'right' also changed retries."
    echo "Goal: merge right into left, resolve the conflict, keep ONE value and"
    echo "      be able to justify it."
    ;;

  reflog)
    cat > cache.py <<'PY'
_cache = {}


def get(key, build):
    if key not in _cache:
        _cache[key] = build()
    return _cache[key]
PY
    commit "Add cache"
    git switch -q -c experiment
    echo "
def clear():
    _cache.clear()" >> cache.py
    commit "Experiment: add clear()"
    echo "
def size():
    return len(_cache)" >> cache.py
    commit "Experiment: add size()"
    git switch -q main
    git branch -D experiment >/dev/null
    echo
    echo "Repo at $LAB. Branch 'experiment' (2 commits) was deleted."
    echo "Goal: recover both commits as a branch named 'experiment' again."
    echo "      Do not retype the code. It still exists."
    ;;

  rebase)
    cat > report.py <<'PY'
def report(rows):
    return "\n".join(rows)
PY
    commit "Add report()"
    git switch -q -c feature
    echo '
def total(rows):
    return len(rows)' >> report.py
    commit "wip"
    echo '
def first(rows):
    return rows[0]' >> report.py
    commit "fix"
    echo '
def last(rows):
    return rows[-1]' >> report.py
    commit "more wip"
    git switch -q main
    cat > README.md <<'MD'
# report tool
MD
    commit "Add README"
    echo
    echo "Repo at $LAB. Branch 'feature' has 3 messy commits and is behind main."
    echo "Goal: 1) rebase feature onto main.  2) squash the 3 commits into one"
    echo "      with a real message."
    ;;
esac

echo
echo "Start with:  cd $LAB && git log --oneline --graph --all && git status"
