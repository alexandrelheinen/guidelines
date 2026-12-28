---
name: branch-sync
description: Sync with origin/main and create or rebase a properly named working branch. Use before starting any code or documentation change, or before opening and updating a pull request.
---

# Branch sync

Ensure work starts from the current tip of `main` and keeps a linear history.

## Procedure

1. Fetch remote refs and prune deleted branches: `git fetch --all -p`.
2. Update local `main` without creating a merge commit: `git checkout main && git pull --rebase origin main`.
3. Create a new branch named `<type>/<slug>` matching the commit types in [workflow/commits.md](../../workflow/commits.md), or add the project's agent prefix when required by [workflow/branching.md](../../workflow/branching.md#naming).
4. If updating an existing open pull request after `main` moved, rebase the feature branch onto `origin/main` instead of merging `main` into the branch.

## Stop points

- Never force-push to `main`.
- Stop and report to the human if a rebase produces non-trivial conflicts whose intent is unclear.

## Deliverables

- Clean working branch rooted at the latest `origin/main`.

## Authoritative references

- [workflow/branching.md](../../workflow/branching.md)
- [workflow/commits.md](../../workflow/commits.md)
