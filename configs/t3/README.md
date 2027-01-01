# T3 Code Settings

Ash's T3 Code setup for both **Elaris coding** and **general chatting**, including personal preferences. Local providers and credentials are never included.

## What's in This Folder

- `settings.json` — Server settings (`~/.t3/userdata/settings.json`), without secrets, credentials, provider instances, local paths, machine/environment IDs, or per-project overrides.
- `client-settings.json` — Interface settings (`~/.t3/userdata/client-settings.json`) that differ from T3's defaults, without machine-specific entries.
- `themes/` — Ash's custom dark theme, Live Glass (`live-glass.json`, green, used by `settings.json`), plus Dusk, Ocean, Violet, Rose, and Mono color options.
- `t3.json.template` — Per-repo `t3.json` starter template (modeled on Ash's Elaris setup: `worktreeSubmodules: "none"`, `UI setup`, `Check`).

> `desktop-settings.json` is omitted because it only stores machine-local window bounds.

## Locked Settings

These worktree and git settings are settled. **Agents: do not change or remove them, in this repo or in a live `~/.t3/userdata/settings.json`, unless Ash names the setting and asks for that change.** General requests such as "clean up", "simplify", "sync", or "remove defaults" do not count. If a live value differs, report it and ask which one to keep.

| Setting | Value |
| --- | --- |
| `defaultThreadEnvMode` | `"worktree"` |
| `fastWorktreeCheckout` | `true` |
| `defaultAutoPull` | `true` |
| `storageCleanup` | 14 days, plus on merge, on delete, and when unchanged |
| `branchNamingMode` | `"semantic"` |
| `pullRequestMergeMethod` | `"squash"` |
| `removeAgentCreditsOnMerge` | `true` |
| `worktreeSubmodules` | leave unset, so each repo's `t3.json` decides |

The Elaris `UI setup` and `Check` actions are locked too.

## Elaris / Coding

- **Worktree-first workflow:** `defaultThreadEnvMode: "worktree"`, `fastWorktreeCheckout: true` (on macOS, clones a cached checkout; on other platforms, recent T3 builds — checked in 0.1.19 nightly — prepare the worktree while you type), `defaultAutoPull: true`. Note that setting `defaultThreadEnvMode: "worktree"` globally intentionally overrides any repo's `t3.json` so all project threads use worktrees.
- **Submodules & Elaris `t3.json`:** `worktreeSubmodules` is intentionally left unset in `settings.json` because T3's precedence is `project override` → `settings.json` → `t3.json` → `defaults`. Elaris has a checked-in `t3.json`: `worktreeSubmodules: "none"` applies automatically, while `UI setup` and `Check` must be imported once per machine via **Settings → Projects → Elaris → Actions → Import scripts**. T3 skips `UI setup` when an agent below Full access creates the worktree; it still runs when you open the thread yourself, including in Claude Auto.
- **Git & PR defaults:** `branchNamingMode: "semantic"`, `pullRequestMergeMethod: "squash"`, `removeAgentCreditsOnMerge: true` (opt-out if you prefer keeping AI co-author lines).
- **Cleanup & resource hygiene:** `storageCleanup` prunes worktrees after 14 days and on merge/delete/unchanged (keeps uncommitted changes, though gitignored files like local `.env` are only protected if `worktreeKeepWhen` is `"any-local-files"`). *Idle compaction* (`"onReturn"`), *resume after limits* (off), and *background activity* (balanced) stay at T3's built-in defaults.
- **Old tool call cleanup:** `deleteOldToolCalls` is left off because it permanently deletes old tool calls and reasoning.
- **Fast utility/writer model:** `textGenerationModelSelection` uses `claude-haiku-5-5` with `effort: low` (which the git/PR writer inherits automatically).
- **Runtime access convention:** Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## General Chat

- **Projectless threads:** Press `mod+alt+n` (`chat.newWithoutProject`) to start a general chat thread without spinning up a git worktree.
- **Chat ergonomics:** `promptSuggestionsEnabled: false` and `threadGroupsEnabled: true` (everything else — `wordWrap`, `Enter` to send, `steer` follow-ups, `toolCallVisibility: "showAll"` — already uses T3's defaults). `mathRenderingEnabled: true` renders LaTeX.

## Personal Preferences

- **Look:** Live Glass theme in dark mode (other colors are in Settings → Appearance once the theme files are copied), `Maple Mono` interface and code font (if installed).
- **Composer context:** `persistComposerContextStrip` keeps branch and worktree controls below the composer after a thread starts.
- **Thread details:** `threadDetailsItems` shows agent tasks, usage limits, context window, machine load, and git actions, and hides project scripts and open in editor.
- **Notifications:** with sound, only when needed.
- **Devices and sharing:** guest sharing, plus `enableDeviceSupport` and `enableAgentDeviceAccess` (agents need both to control simulators and emulators).
- **Beta features:** workflows (`workflowsEnabled`, run from `~/.t3/workflows/`), background compaction, and thread pop-out windows.

Favorites, model lists, microphones, and project overrides are left out because they depend on the machine.

## For Agents

When applying this setup on a new or existing machine, **deep-merge** into the existing files in `~/.t3/userdata/`. **Never overwrite a file, and never silently replace a value that is already set:** add missing keys, then list every key whose existing value differs from the repo and ask the user before changing any of them.

1. Fetch `configs/t3/settings.json` from `https://github.com/Ashur-D/.agents` (raw URL: `https://raw.githubusercontent.com/Ashur-D/.agents/main/configs/t3/settings.json`) and deep-merge it into `~/.t3/userdata/settings.json`.
   - Copy `configs/t3/themes/*.json` to `~/.t3/userdata/themes/`, asking before replacing a theme file that differs.
   - Quit the desktop T3 app, then deep-merge `configs/t3/client-settings.json` into `~/.t3/userdata/client-settings.json`.
   - If the user is not Ash, ask before applying the **Personal Preferences**.
2. **Always preserve existing machine-local keys**, especially:
   - `providerInstances` (local providers, API keys, tokens, credentials, binary/home paths)
   - `projectSettingsOverrides` and `projectScriptOverrides` (per-machine project IDs)
   - `favorites`, `providerModelPreferences`, `usageModelAliases`
   - `previousWorktreesDirectories`, `environmentIcon`, `voiceMicrophone`, `voiceMicrophones`, `projectSettingsFolded`, `providerDisplayNamesMigrated`, and `*_SetAt` / `onboardingCompletedAt` timestamps
3. **Map the utility-model provider ID:** `claudeAgent` in `textGenerationModelSelection` is the default Claude provider instance ID. If the target machine uses a different Claude `providerInstances` key, map `instanceId` to that local provider (or keep the machine's existing utility model if no Claude provider is configured).
4. **Existing installations:** Review `storageCleanup` (if you keep gitignored files in worktrees) and `removeAgentCreditsOnMerge` (personal attribution preference) before merging. Check for any legacy keys listed under **Migrating from an Earlier Version** below and offer to remove them rather than deleting them silently.
5. Validate JSON before writing. Server `settings.json` reloads live (no server restart needed).
6. **Do not** copy `configs/t3/t3.json.template` into any repository as `t3.json` unless the user explicitly asks.

## Migrating from an Earlier Version

Because deep-merge never deletes keys, anyone who applied an earlier revision of this preset (PRs #2–#8) may still have keys that were later removed. Remove these from your live files unless you deliberately want them:

- **`~/.t3/userdata/settings.json`:**
  - `worktreeSubmodules` (was `"top-level"`, which blocks a repo's `t3.json` from setting its own submodule mode)
  - `sourceControlWriterModelSelection` (redundant — inherits `textGenerationModelSelection`)
  - `idleCompaction` (redundant — `"onReturn"` is T3's default)
  - `githubStarPromptDismissed`
  - `deleteOldToolCalls` (permanently deletes old tool calls)
- **`~/.t3/userdata/client-settings.json`:** review any keys from PRs #2–#3 that are not in the current `client-settings.json` (such as `githubStarPromptDismissed` and `labsWarningAccepted`) before deleting them.
- **`~/.t3/userdata/keybindings.json`:** remove or reset if you copied the old full default list from an earlier revision.
