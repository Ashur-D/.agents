# T3 Code Settings

Portable baseline settings for T3 Code (`~/.t3/userdata/settings.json`) and a per-repo `t3.json` template for worktree setup.

Files in this directory:

- `settings.json` — Recommended general T3 Code server preferences with all secrets, credentials, provider instances, local paths, machine IDs, and per-project overrides stripped.
- `t3.json.template` — Per-repo `t3.json` template with placeholders and comments for automating worktree setup.

## What Each Setting Does

### Worktrees & Git

| Setting | Value | What it does |
| :--- | :--- | :--- |
| `defaultThreadEnvMode` | `"worktree"` | Starts new threads in isolated git worktrees by default instead of the main checkout. |
| `fastWorktreeCheckout` | `true` | Uses T3 Code's faster worktree checkout path when creating new thread worktrees. |
| `worktreeSubmodules` | `"top-level"` | Initializes only top-level git submodules when creating a new worktree (avoids slow recursive submodule fetches; repos with custom setup scripts can override this to `"none"` in `t3.json`). |
| `defaultAutoPull` | `true` | Automatically pulls latest upstream changes when starting work from a base branch. |
| `branchNamingMode` | `"semantic"` | Generates semantic branch names (e.g. `feat/...`, `fix/...`) instead of random names. |
| `pullRequestMergeMethod` | `"squash"` | Uses squash-and-merge by default when merging pull requests from T3 Code. |
| `removeAgentCreditsOnMerge` | `true` | Strips AI co-author / agent attribution lines from commit messages when merging. |

### Storage & Cleanup

| Setting | Value | What it does |
| :--- | :--- | :--- |
| `storageCleanup.worktreeAfterDays` | `14` | Automatically removes stale worktrees after 14 days of inactivity. |
| `storageCleanup.worktreeOnMerge` | `true` | Deletes a thread's worktree once its PR is merged. |
| `storageCleanup.worktreeOnDelete` | `true` | Deletes a thread's worktree when the thread is deleted. |
| `storageCleanup.worktreeUnchanged` | `true` | Cleans up worktrees that have no uncommitted changes or commits. |
| `deleteOldToolCalls` | `true` | Prunes old stored tool-call payloads to keep local state compact. |

### Writer & Utility Models

| Setting | Value | What it does |
| :--- | :--- | :--- |
| `sourceControlWriterModelSelection` | `claudeAgent` / `claude-haiku-5-5` (`effort: low`) | Fast, low-effort model used to draft commit messages, PR titles, and PR descriptions. |
| `textGenerationModelSelection` | `claudeAgent` / `claude-haiku-5-5` (`effort: low`) | Fast, low-effort model used for lightweight text generation (thread titles, branch names, summaries). |

> If a machine does not have the `claudeAgent` provider enabled (or uses a different instance ID), adjust `instanceId` and `model` to a fast model available on that machine.

### Threads, UI & Devices

| Setting | Value | What it does |
| :--- | :--- | :--- |
| `idleCompaction` | `"onReturn"` | Compacts idle threads when you return to them rather than mid-background. |
| `threadGroupsEnabled` | `true` | Enables grouping related threads in the sidebar. |
| `promptSuggestionsEnabled` | `false` | Turns off inline next-prompt suggestions. |
| `projectSettingsFolded` | `true` | Keeps project settings collapsed by default in the UI. |
| `defaultTheme` | `"live-glass"` | Sets the default UI theme. |
| `defaultAppearance` | `"dark"` | Uses dark mode by default. |
| `enableDeviceSupport` | `true` | Enables iOS Simulator / Android Emulator device panel integration. |
| `enableAgentDeviceAccess` | `true` | Allows agents to interact with connected simulators/emulators via T3 device tools. |
| `guestSharingEnabled` | `true` | Enables guest sharing links for threads. |
| `githubStarPromptDismissed` | `true` | Suppresses the GitHub star prompt banner on fresh installs. |

## For Agents

When setting up T3 Code on a new machine, apply these defaults by **merging** — never overwriting — the existing server settings file:

1. Fetch `t3/settings.json` from `https://github.com/Ashur-D/.agents` (raw URL: `https://raw.githubusercontent.com/Ashur-D/.agents/main/t3/settings.json`).
2. Read the machine's existing `~/.t3/userdata/settings.json` (if the file does not exist yet, start from `{}`).
3. **Merge** the keys from `t3/settings.json` into the existing JSON object.
   - **Never overwrite the whole file.**
   - **Keep all existing machine-local keys intact**, especially:
     - `providerInstances` (local providers, API keys, tokens, credentials, binary/home paths)
     - `projectSettingsOverrides` and `projectScriptOverrides` (per-machine project IDs and local overrides)
     - `favorites`, `providerModelPreferences`, and `usageModelAliases`
     - `previousWorktreesDirectories`, `environmentIcon`, and any `*_SetAt` timestamps
   - For nested preference objects like `storageCleanup`, merge their keys so any extra local keys are preserved.
   - Check whether `claudeAgent` is enabled in the machine's `providerInstances`; if not, keep the machine's existing `sourceControlWriterModelSelection` / `textGenerationModelSelection` or ask the user which fast model to use.
4. Validate that the resulting file is valid JSON and write it back to `~/.t3/userdata/settings.json`.
5. **No restart is required** — T3 Code watches `~/.t3/userdata/settings.json` and reloads changes live.
