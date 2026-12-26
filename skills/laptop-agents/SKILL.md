---
name: laptop-agents
description: Use when the user asks to run, send, build, test or continue work on their laptop from the desktop, or wants several agents working in parallel there. Trigger phrases include "on the laptop", "send this to the laptop", "use my laptop", "run a few agents on the laptop".
---

# Laptop Agents

Hand work from the desktop to agents on the user's laptop, then bring back
one combined answer. The laptop has more RAM, so builds, full test suites and
parallel fixes belong there.

Invoking this skill is the user's request to delegate. It does not authorize
commits, pushes, pull requests, comments or system upgrades.

## 1. Find the laptop

Read `local.md` next to this file for the laptop's label and any machines to
avoid. It is not in git. If it is missing, ask the user which linked machine is
the laptop, then create it.

Call `t3_environment_links` and use the entry with that label. Read its
`environmentId` from the result each time.

- **Machines listed under "Do not use":** never send work there.
- **Not listed or expired:** call `t3_environment_link` with the
  laptop's label as the hint, then end the turn. The result arrives as a message.
- **Unreachable:** say so and ask the user to wake it. Do not run the work on
  the desktop or another machine instead.

Then, with that `environmentId`:

- `t3_environment_read`: note free memory, disk and CPU load.
- `orchestrator_capabilities`: once per thread, to confirm the provider and model.
- `t3_project_list`: find the project. `delegate_task` fails with
  `target_required` when `target.projectId` is missing.

If the repository is not registered there, look for an existing checkout first,
since Elaris lives in `~/Projects/elaris`. Register it with `t3_project_create`,
or clone with `t3_project_clone` into `~/Projects/<name>` and then register it.
Use the laptop's "No project" entry only for work that needs no repository.

## 2. Split the work

| Situation | Agents |
|---|---|
| One task, or steps that depend on each other | 1 |
| Independent fixes or questions | 1 each, at most 3 at a time |
| Several tasks that edit the same files | 1, doing them in order |

- Tasks that edit a repository in parallel each need `isolation: "worktree"`.
  If that is refused, run them one after another.
- Run one heavy build at a time, with at most 12 compile jobs in total across
  all agents. Check for a build that is already running before starting another.
- With more than 3 tasks, start the next when one finishes.

## 3. Write each brief

The agent sees only the brief. The laptop does not have the desktop's files,
memory notes, uncommitted edits or unpushed branches. Fill in every line:

```
Goal: <one outcome>
Repository and base: <path, branch, commit reachable from the laptop>
Context: <bug, evidence, relevant file paths, decisions already made>
Project rules: <the actual rules from the desktop's notes, not a path to them>
Allowed: <edit, install X, build with --jobs N>
Not allowed: commit, push, open PRs, post comments, upgrade the system, <others>
Done when: <checks that must pass>
Before a long build: check AC power in /sys/class/power_supply. On battery,
  stop and report that the laptop must be plugged in.
If sudo is needed: call request_secret with delivery "file". Never ask in chat.
Report: what changed, checks run with real results, worktree path and branch,
  screenshots for visible changes, anything skipped or unverified.
```

Change "Not allowed" only for things the user approved in this request. Leave
passwords, tokens and private details out of the brief. If the work depends on
unpushed commits, ask before pushing them to a public repository, or include
the patch in the brief.

## 4. Start and wait

Call `delegate_task` once per task with `mode: "async"`, a short `title`, and
`target` holding `environmentId`, `projectId`, `providerInstanceId` and `model`.
Use this thread's provider and model unless the user names another.

Tell the user what started, with each returned `link` copied exactly, and
anything they must do, such as plugging the laptop in. Then end the turn. A
finished task wakes this thread, so do not poll.

These threads have no sidebar row of their own. The user can open them from the
parent thread's **Subagents** tab in the right panel.

## 5. Bring it back

As each task finishes, check its report against "Done when". A task that stopped
early is not done. For a follow-up, use `t3_thread_send` to the same thread so it
keeps its context.

When all are finished, reply once with:

1. What is ready, and what failed or is blocked.
2. For each task: the result, the checks that ran, and its thread link.
3. Conflicts between the changes, if any.
4. The decisions the user needs to make, such as trying a fix or opening a PR.

Files the agents made are on the laptop. Give their paths as laptop paths, not
as links that would open on the desktop.
