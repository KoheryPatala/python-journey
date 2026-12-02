# Git drills

Six drills, one per checkpoints in `notes/git.md`. Each builds a disposable repo
in `/tmp/git-lab` so you can break things for free.

```bash
cd ~/Documents/Project2/git-drills
./setup.sh staging
cd /tmp/git-lab
```

Re-running a drill wipes `/tmp/git-lab` and starts over. That is the point.

---

## 1. `staging` — stage part of a file

**Goal:** commit only the `greet()` change, leave `farewell()` untouched in the
working tree.

Try `git diff`, then `git add -p`. You want the first hunk, not the second.
`git diff --staged` proves you staged the right thing before committing.

**You've got it when:** `git show --stat HEAD` touches `app.py`, `git diff` still
shows the farewell edit, and commit `HEAD` is clean.

## 2. `undo` — unwind four states at once

You have an unwanted commit (keep its code), a staged change, an unstaged
change, and an untracked file.

Order that works: unstage → uncommit (soft) → commit the real work. Don't lose
the untracked file.

**You've got it when:** `git status` is clean except deliberate leftovers,
`git log --oneline` no longer says "wip", and `subtract()` still works.

## 3. `pushed` — undo history that's already public

The `+ 1` bug is on the remote. `reset` would require a force push; that's the
wrong tool here.

**You've got it when:** `git log --oneline` shows a new `Revert "Add average()"`
commit on top, `git push` succeeds without `--force`, and `bug.py` no longer has
the `+ 1`.

## 4. `conflict` — resolve without panic

You're on `left`; merge `right`.

Read the conflict markers carefully: `<<<<<<<` is yours, `>>>>>>>` is theirs.
Decide the value, delete all three marker lines, then `git add` and
`git merge --continue`.

**You've got it when:** `git status` is clean, `git log --graph` shows the merge,
and `config.py` contains exactly one `retries` line.

## 5. `reflog` — recover a deleted branch

`experiment` was deleted with two real commits on it. They are still in the
object database and in `git reflog`.

**You've got it when:** `git branch` lists `experiment` again, and
`git log --oneline experiment` shows both commits with the original messages.

## 6. `rebase` — clean up your own branch

`feature` is three messy commits behind `main`.

1. `git switch feature && git rebase main`
2. `git rebase -i HEAD~3` → `pick` the first, `squash` the other two, write a
   message that describes the whole change.

**You've got it when:** `git log --oneline` on `feature` is two commits
(`main`'s + one clean feature commit) and the functions still work.

---

## After each drill

Say out loud, in one sentence, what command actually moved the data between the
working tree, the index, and the repository. If you can't, redo the drill
tomorrow — that's the whole lesson.
