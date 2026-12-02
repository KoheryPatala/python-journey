# Git cheat sheet

Three areas. Everything in Git is moving changes between them.

```
 working directory        staging area           repository
 (files you edit)  --add-->  (next commit)  --commit-->  (history)
```

A branch is just a pointer to a commit. `HEAD` is a pointer to your current branch.

## Daily loop

```bash
git status                     # read this first, always
git diff                       # unstaged changes
git diff --staged              # what you're about to commit
git add -p                     # stage hunk by hunk (better than `git add .`)
git commit -m "Add word count"
git log --oneline --graph --all
```

## Undo

| Situation | Command |
|---|---|
| Unstage a file, keep changes | `git restore --staged file` |
| Discard unstaged changes | `git restore file` |
| Fix the last commit message | `git commit --amend` |
| Add a forgotten file to last commit | `git add file && git commit --amend --no-edit` |
| Uncommit but keep changes staged | `git reset --soft HEAD~1` |
| Uncommit and unstage, keep changes | `git reset HEAD~1` (mixed, the default) |
| Nuke everything since last commit | `git reset --hard HEAD` |
| Undo a **pushed** commit | `git revert <hash>` (makes a new commit — safe) |
| Recover anything "lost" | `git reflog` |

`reset` rewrites history — only for commits that aren't pushed. `revert` is for commits that are.

## Branches

```bash
git switch -c feature        # create and switch
git switch main
git branch -d feature        # delete if merged (-D to force)
git merge feature            # merge feature into current branch
git rebase main              # replay current branch on top of main
```

**Merge vs rebase:** merge preserves history and adds a merge commit; rebase rewrites your branch to look linear. Rule of thumb: rebase your *own unpushed* branch, merge shared branches.

## Conflict, in order

```bash
git status                   # lists "both modified" files
# open the file, find <<<<<<< ======= >>>>>>>, keep what you want,
# delete all three marker lines
git add <resolved-file>
git merge --continue         # or: git rebase --continue
git merge --abort            # escape hatch, back to before the merge
```

## Remotes

```bash
git remote -v
git fetch origin             # download, don't change your branch
git pull                     # fetch + merge (can conflict)
git pull --rebase            # fetch + rebase (linear)
git push -u origin main      # first push sets upstream
git push                     # after that
git push --force-with-lease  # overwrite remote, but only if nobody else pushed
```

## Rescue: reflog

```bash
git reflog                   # every place HEAD has been, ~90 days
git switch -c recovered <hash>   # branch from a moment you "lost"
git reset --hard <hash>          # or jump straight back to it
```

Nothing committed is truly gone until garbage collection runs. Reflog first, panic never.

## Stash

```bash
git stash push -m "half-done parser"
git stash list
git stash pop
```

## Gotchas

- **Detached HEAD** — you checked out a commit, not a branch. `git switch -` to get out, or `git switch -c name` to keep the work.
- `git add .` stages everything, including files you meant to keep out. Prefer `-p`, or check `status` after.
- `.gitignore` only affects **untracked** files. Already-tracked file? `git rm --cached file`.
- Commit messages: describe *why*. `Fix off-by-one in chunk()` beats `update`.
