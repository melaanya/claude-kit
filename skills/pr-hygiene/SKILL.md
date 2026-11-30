---
name: pr-hygiene
description: Check a branch before it becomes a pull request. Use when the user says the work is done, asks to prepare or tidy a PR, asks for a PR description, or asks whether a branch is ready for review. Covers branch state, version and changelog, a diff check against the personal rules, test triage and the hand-off.
---

# PR hygiene

Run these steps in order. Report each result. Fix small problems in the diff.
Ask before larger changes.

## 1. Branch

- Fetch the remote first. Never compare against a stale local ref.
- If the branch is behind the main branch, rebase onto it. Do not merge.
- If the branch is already on the remote, ask before you rebase. A rebase
  means a force-push later, and others can have the branch.
- Check the diff for one topic. If it holds unrelated changes, list them and
  suggest a separate PR for them.

## 2. Version and changelog

- If the repo enforces version bumps, check that the version changed.
- Check that the CHANGELOG has a matching entry in the same change.

## 3. Diff check

Read the full diff against the main branch. Check it against the personal
rules (Python style and Tests sections) and the project CLAUDE.md. Also check:

- Existing helpers are reused. No new function duplicates one that exists.
- No debug prints, stray TODOs, commented-out experiments or dead code.
- No secrets, credentials or local paths.

Check only lines the branch changes. Do not fix old code it does not touch.

## 4. Tests

- Run lint, format and type checks that the project uses.
- Run the tests that cover the changed code and that this machine can run.
- List the tests you did not run and why (for example, they need a GPU).
  These are left to CI.

## 5. Hand-off

Write a PR description draft:

- **What**: the change in two or three lines.
- **Why**: the problem it solves.
- **Testing**: what you ran, and what CI still checks.
- **Notes**: follow-ups or risks, if any.

Stop there. Do not commit, push or open the PR. The user checks the diff and
does that.
