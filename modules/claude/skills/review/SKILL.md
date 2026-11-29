---
name: review
description: Fresh review of the whole project; files real findings as issues (GitHub or GitLab) and closes issues that no longer apply. No code changes. Use when the user asks for a review, audit or health check of the project.
user-invocable: true
---

# Review

## 1. Setup

- `git fetch --prune`, then review a detached worktree at the head of the
  integration branch (`origin/dev` if the repo has one, else the default branch).
  Never the local checkout: it may be behind. Name the reviewed commit in the report.
- Tracker from `git remote`: `gh` for GitHub, `glab` for GitLab. Templates,
  labels, milestone (the current sprint), assignee and language of issues come
  from the repo's `CLAUDE.md`/`AGENTS.md` and existing issues; they override
  the defaults below.
- Own database, port and env for every run; never touch the user's containers.

## 2. Analyze

Learn purpose, stack and flows from the repo and `docs/`. Then go through every
pass and write down per pass what was checked, so nothing ends up unlooked:

1. **Gates:** format, lint, typecheck, tests, build, dependency audit. A broken
   gate is a finding; do not repair it. A green gate that checks almost nothing
   (default lint preset, no test for a module) is a finding too.
2. **Destructive and external paths:** every write, delete, sync and retry
   against the DB or an outside service. Ask what happens with duplicates,
   reruns, partial failure, concurrent requests, a deleted or expired remote,
   a reconnect with another account. Write a failing script when unsure.
3. **Input limits:** size, count, length, encoding, malformed files, missing
   auth, foreign IDs.
4. **User flows:** run the app and walk each flow at phone and desktop size,
   light and dark, with errors, interruptions, double clicks and empty states.
   Run axe.
5. **Live services:** a fake shows only what we believe the service does. Test
   each integration live where credentials exist (ask via `request_secret`);
   otherwise list it under not checked.
6. **Deploy:** the deployed version matches the tested commit; headers and
   config on the live URL match the code.
7. **Docs and rules:** architecture, test plan, legal pages and `CLAUDE.md`
   against the code. Each rule in `CLAUDE.md` that a linter, type or test could
   enforce but does not is a finding. Secrets or personal data in tracked files,
   generated ones included.
8. **Tracker:** closed issues whose acceptance criteria are not met, stale
   status labels, open issues already done.

## 3. Compare with the issues

Load all issues (open and closed), and again right before filing; others file
in parallel.

- Covered by an open issue: add the new facts as a comment, otherwise skip.
- Covered by a closed `wontfix` issue: skip.
- An open issue whose problem is gone: close it with a one-line reason.

## 4. File

One issue per finding: title `area: problem`, body with what is wrong, where
(`file:line` on the reviewed commit), how it was shown (measured, reproduced or
read only), the fix, and how to keep it from coming back (lint rule, test, type;
a doc rule only as last resort). Label `bug` for defects, `enhancement` for
improvements, `later` if it can only be done later, `blocked` if it waits on
something outside the repo.

Small findings go together into one checklist issue per area, so none is lost.
A finding whose fix is to keep things as they are is no issue.

Write bodies to files and pass them by file, never inline in the shell
(backticks and umlauts break). File in dependency order and link related
issues. Afterwards read back a sample: labels, milestone, assignee, links.

## 5. Report

Reply with the reviewed commit, filed, commented and closed issues with links,
per pass what was checked, what was not checked and why, and the one next round
that would most likely find more. Commit nothing.
