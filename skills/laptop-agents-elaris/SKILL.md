---
name: laptop-agents-elaris
description: Use when the user wants Elaris work (the Rust browser built on Ladybird) built, fixed, tested or tried on their laptop, or wants several agents working on Elaris there. Trigger phrases include "fix this Elaris bug on the laptop", "test Elaris on the laptop", "send this Elaris PR to the laptop".
---

# Laptop Agents: Elaris

**REQUIRED:** load the `laptop-agents` skill and follow it. This skill only adds
what is specific to Elaris. All of its limits on commits, pushes and pull
requests still apply.

The checkout on the laptop is `~/Projects/elaris`.

## Testing real web pages

Do not compile Ladybird. A GitHub workflow builds it when a push to `main`
changes the engine, and Elaris can download that build.

Copy this into the brief of any agent that needs real pages:

```
To test real web pages, run `./elaris run <url>`. It downloads a ready-made
Ladybird built from `main`. Do not compile Ladybird.
First run `gh auth status`: the download needs GitHub CLI signed in. If it is
not, stop and report that the user must run `gh auth login` on the laptop.
If there is no matching build, stop and report that. Do not compile instead.
```

There is no matching build when:

- the branch changes engine files, since the workflow only runs for `main`
- the newest successful build is more than seven days old

Fixes that only change the interface do not need the engine. Have the agent
build with `./elaris build --ui`.
