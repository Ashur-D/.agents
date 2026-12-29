---
name: manage-threads
description: Use when one T3 Code thread is coordinating others for the user, such as starting a thread per feature, checking on threads and pull requests, pausing or resuming threads, tidying up after a merge, or deciding what can wait. Trigger phrases include "make a thread for this", "check the status", "continue what was paused", "this got merged", "what can I save for later".
---

# Manage Threads

This thread starts, checks and tidies other threads. It writes no feature code
unless the user asks it to.

Read `local.md` next to this file first. It holds the thread group, accounts,
models, paths and project notes, and is not in git. If it is missing, find what
you can with `t3_thread_list` and `orchestrator_capabilities`, ask for the rest,
then create it. This repository is public: keep ids, private paths and
unreleased security work out of `SKILL.md`.

## Permissions

| Action | Rule |
|---|---|
| Start a thread | When the user asks for one |
| Push, open a PR, comment on an issue | Only when the user says yes to that one |
| Create an issue for a thread's work | When the user asks, or `local.md` says it is standing |
| Merge | Never; maintainers do it |
| Restart a thread the user stopped | Only when they name that thread |
| Credit an AI in commits or PRs | Never |

"Continue everything that was paused" does not include threads the user stopped
on purpose. Keep those listed in `local.md` and check it before resuming any.

"Make a thread" is not "make a PR". If a request could mean either, the thread
stops after showing its result.

## Start a thread

1. Look at any screenshot and find the relevant code, so the brief starts from
   facts. Search open PRs, issues and threads for the same work.
2. Launch with `t3_thread_launch`: one topic, its own worktree from
   `origin/main`, and the account, model and effort the user named, or else the
   defaults in `local.md`.
3. Add it to the project's group with `t3_thread_group`.
4. Give it an issue, if the project tracks work that way (see below).
5. Give the user its link, what it will do, and where it will stop and ask.

The new thread sees only its brief. Include:

- the user's own words, and the full path of each screenshot
- what you found, marked as checked or as a guess
- what to deliver, and what must keep working
- other threads touching the same area, and who owns which part
- the project's rules and PR guide, by path
- how to run builds on this machine
- where to stop: by default, commit locally, show the result, ask before pushing

To correct a thread, send with `steer`. If it comes back `queued`, use
`t3_queue` to promote it once the thread is running, so it can't finish the old
request first.

## Design questions

Brief the thread to discuss first and build later:

1. It takes stock of how things work today.
2. It asks the second model for its own view before sharing one, then they
   discuss it, three exchanges at most.
3. It shows the user two or three options beside today's version, as pictures,
   or GIFs for motion, with a recommendation.
4. It waits. Mockup code stays uncommitted until the user picks.

## Issues and the tracker

Every thread working on a change has one issue. Questions, stopped threads and
plans nobody has approved don't need one.

1. Search open and closed issues for the same problem. Link an existing one only
   if its description matches, not just its title. A closed issue about a
   different bug is not a match.
2. Otherwise create one from the repository's template: the problem, how to
   reproduce it, and what should happen. Use existing labels, assign the user,
   and don't promise a design that is still undecided. Issues may be public.
3. Reference it from the PR the way the project asks, often `Refs #N` so that
   merging doesn't close it. Link it to the thread with `link_issue`, note it in
   the to-do file, and tell the thread if it is running.
4. Set its status in the tracker:

| Status | When |
|---|---|
| Backlog | Not fixed, nobody working on it |
| Todo | Agreed to do next |
| In Progress | A thread or draft PR is working on it |
| In Review | A PR is ready for review |
| Done | The fix is verified, not only merged |

Before writing to a tracker, check who shares the workspace and whether it syncs
somewhere public. Don't import chat history into a shared one. Change only the
cards the user approved, read each one before and after, and never mark one Done
or Duplicate from its title alone.

If a tracker needs an API key, ask for it with `request_secret` and `delivery`
`file`, use it for that job only, delete the file, and remind the user to revoke
the key.

## Heavy work

- Use the project's shared build queue, if it has one. Combine tests and
  captures into few builds.
- For the laptop, use the `laptop-agents` skill. Check that it is reachable
  before telling threads to use it.
- A message to an idle thread starts a paid turn. Message only threads that will
  act on it, and say when it is not a go-ahead.

## Status checks

Read the threads and the live PR state every time; don't answer from memory.
Report in plain language, in this order:

1. Problems affecting the user now.
2. What needs their decision, with a recommendation for each.
3. What is waiting on someone else.
4. What merged, and whether it has been tidied up.

For "what can wait", say what is safe to leave and what is not. A cancelled
check is not a failed one: read why before reporting it.

## After a merge

Do this without being asked, for each merged PR:

1. Wait until its thread has finished.
2. Check its worktree for uncommitted edits, stashes, commits missing from the
   PR and running processes.
3. If all are clear, settle the thread and remove the worktree. Git needs
   `--force` when it has submodules, so do step 2 first.
4. If anything is left over, keep the worktree and tell the user what is in it.

Leave its issue open until the fix is verified; the maintainers close it. Keep the
branch, and any branch holding pictures the PR still shows. Don't
settle a thread that has another open PR.

## Pause and resume

- **Pause:** interrupt the thread, note what is unfinished and where, and check
  that no scheduled task will restart it.
- **Resume:** read its last messages first, then send the remaining steps. Its
  earlier permissions still apply, and nothing new is allowed.
- When an account hits its limit, say which threads stopped and when it resets.
  Ask before moving work to another account or model.

## When you get something wrong

Say so plainly, undo what is safe to undo, and add the rule to this skill or to
`local.md` so it doesn't happen again.
