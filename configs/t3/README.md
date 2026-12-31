# T3 Code Settings

Portable T3 Code workflow setup for both **Elaris coding** and **general chatting** — without overriding your own theme, fonts, or local providers.

## What's in This Folder

- `settings.json` — Minimal server workflow preferences (`~/.t3/userdata/settings.json`) with all secrets, credentials, provider instances, local paths, machine/environment IDs, per-project overrides, internal flags, and personal theme/device toggles stripped.
- `personal/settings.json` and `personal/client-settings.json` — Ash's own preferences (see **Ash's Personal Settings (Optional)** below).
- `themes/live-glass.json` — Ash's custom dark theme, used by `personal/settings.json`.
- `t3.json.template` — Per-repo `t3.json` starter template (modeled on Ash's Elaris setup: `worktreeSubmodules: "none"`, `UI setup`, `Check`).

> `desktop-settings.json` is omitted because it only stores machine-local window bounds.

## Elaris / Coding

- **Worktree-first workflow:** `defaultThreadEnvMode: "worktree"`, `fastWorktreeCheckout: true` (on macOS, clones a cached checkout; on other platforms, recent T3 builds — checked in 0.1.19 nightly — prepare the worktree while you type), `defaultAutoPull: true`. Note that setting `defaultThreadEnvMode: "worktree"` globally intentionally overrides any repo's `t3.json` so all project threads use worktrees.
- **Submodules & Elaris `t3.json`:** `worktreeSubmodules` is intentionally left unset in `settings.json` because T3's precedence is `project override` → `settings.json` → `t3.json` → `defaults`. Elaris has a checked-in `t3.json`: `worktreeSubmodules: "none"` applies automatically, while `UI setup` and `Check` must be imported once per machine via **Settings → Projects → Elaris → Actions → Import scripts**. T3 skips `UI setup` when an agent below Full access creates the worktree; it still runs when you open the thread yourself, including in Claude Auto.
- **Git & PR defaults:** `branchNamingMode: "semantic"`, `pullRequestMergeMethod: "squash"`, `removeAgentCreditsOnMerge: true` (opt-out if you prefer keeping AI co-author lines).
- **Cleanup & resource hygiene:** `storageCleanup` prunes worktrees after 14 days and on merge/delete/unchanged (keeps uncommitted changes, though gitignored files like local `.env` are only protected if `worktreeKeepWhen` is `"any-local-files"`). *Idle compaction* (`"onReturn"`), *resume after limits* (off), and *background activity* (balanced) stay at T3's built-in defaults.
- **Optional Labs DB cleanup:** `deleteOldToolCalls: true` is intentionally omitted from `settings.json` because it permanently deletes old tool calls/reasoning (2d for idle subagents, 30d for other threads once the DB exceeds 1 GiB). Enable it manually in Settings → Labs if you want it.
- **Fast utility/writer model:** `textGenerationModelSelection` uses `claude-haiku-5-5` with `effort: low` (which the git/PR writer inherits automatically).
- **Runtime access convention:** Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## General Chat

- **Projectless threads:** Press `mod+alt+n` (`chat.newWithoutProject`) to start a general chat thread without spinning up a git worktree.
- **Chat ergonomics:** `promptSuggestionsEnabled: false` and `threadGroupsEnabled: true` (everything else — `wordWrap`, `Enter` to send, `steer` follow-ups, `toolCallVisibility: "showAll"` — already uses T3's defaults). Optional: turn on **Math Rendering** (`mathRenderingEnabled: true`) in Settings if you want LaTeX rendered in general chat.

## Ash's Personal Settings (Optional)

Kept separate from the shared `settings.json` so peers keep their own theme, fonts, and layout. To get Ash's full setup, apply the shared `settings.json` first, then:

1. Copy `configs/t3/themes/live-glass.json` to `~/.t3/userdata/themes/live-glass.json`.
2. Deep-merge `configs/t3/personal/settings.json` into `~/.t3/userdata/settings.json`:
   - Live Glass theme in dark mode
   - Guest sharing
   - Device support, plus agent access to simulators and emulators (agents need both)
   - `deleteOldToolCalls`, which **permanently deletes** old tool calls and reasoning
3. Quit the desktop app, then deep-merge `configs/t3/personal/client-settings.json` into `~/.t3/userdata/client-settings.json`:
   - `persistComposerContextStrip`: keep branch and worktree controls below the composer after a thread starts
   - `threadDetailsItems`: which items the thread details show (agent tasks, usage limits, context window, machine load, git actions, and so on)
   - Notifications with sound, only when needed
   - Load balancing on, environment identification off, math rendering on, English speech input
   - `Maple Mono` as the code font (if installed)

Favorites, model lists, microphones, and project overrides are left out because they depend on the machine.

## For Agents

When applying this setup on a new or existing machine, **deep-merge** into the existing files in `~/.t3/userdata/` — **never overwrite**:

1. Fetch `configs/t3/settings.json` from `https://github.com/Ashur-D/.agents` (raw URL: `https://raw.githubusercontent.com/Ashur-D/.agents/main/configs/t3/settings.json`) and deep-merge it into `~/.t3/userdata/settings.json`.
   - Only apply **Ash's Personal Settings (Optional)** (`configs/t3/personal/` + `configs/t3/themes/live-glass.json`; quit the desktop T3 app before editing `client-settings.json`) if the user is Ash or asks for it.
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

Because deep-merge never deletes keys, anyone who applied an earlier revision of this preset (PRs #2–#8) may still have keys that were later removed. Remove these from your live files unless you deliberately want them (several are set on purpose by `personal/`, so keep those if you applied it):

- **`~/.t3/userdata/settings.json`:**
  - `worktreeSubmodules` (was `"top-level"`, which blocks a repo's `t3.json` from setting its own submodule mode)
  - `guestSharingEnabled`, `deleteOldToolCalls`, `enableAgentDeviceAccess`, `enableDeviceSupport`
  - `sourceControlWriterModelSelection` (redundant — inherits `textGenerationModelSelection`)
  - `idleCompaction` (redundant — `"onReturn"` is T3's default)
  - `githubStarPromptDismissed`
  - `defaultTheme` and `defaultAppearance` (only if you did not want **Ash's Personal Settings**)
- **`~/.t3/userdata/client-settings.json`:** earlier revisions (PRs #2–#3) included non-default client settings beyond `mathRenderingEnabled` (such as `notificationMode`, `inAppNotificationsEnabled`, `loadBalancingEnabled`, `environmentIdentificationMode`, `speechLanguage`, `githubStarPromptDismissed`, `labsWarningAccepted`, and `threadDetailsItems`) — review those keys before deleting them.
- **`~/.t3/userdata/keybindings.json`:** remove or reset if you copied the old full default list from an earlier revision.
