# T3 Code Settings

Portable T3 Code setup for both **Elaris coding** and **general chatting**.

## What's in This Folder

- `settings.json` — Server preferences (`~/.t3/userdata/settings.json`) with all secrets, credentials, provider instances, local paths, machine/environment IDs, and per-project overrides stripped.
- `client-settings.json` — Client/UI preferences (`~/.t3/userdata/client-settings.json`) with machine-specific state (window bounds, microphone device IDs, timestamps, provider-specific model lists) removed.
- `keybindings.json` — Keyboard shortcuts (`~/.t3/userdata/keybindings.json`), including `mod+alt+n` → `chat.newWithoutProject`.
- `themes/live-glass.json` — Custom dark theme referenced by `defaultTheme: "live-glass"`.
- `t3.json.template` — Per-repo `t3.json` template mirroring Elaris's worktree setup (`worktreeSubmodules: "none"`, `UI setup`, `Check`).

> `desktop-settings.json` is intentionally omitted because it only stores machine-local window bounds.

## Elaris / Coding

- **Worktree-first workflow:** `defaultThreadEnvMode: "worktree"`, `fastWorktreeCheckout: true`, `defaultAutoPull: true`, `worktreeSubmodules: "top-level"` globally (overridden to `"none"` in `t3.json.template` for Elaris so `./elaris setup --ui --skip-system-deps` handles setup).
- **Git & PR defaults:** `branchNamingMode: "semantic"`, `pullRequestMergeMethod: "squash"`, `removeAgentCreditsOnMerge: true`.
- **Cleanup & resource hygiene:** `storageCleanup` prunes worktrees after 14 days and on merge/delete/unchanged (keeping uncommitted changes), `deleteOldToolCalls: true`, `idleCompaction: "onReturn"`. *Resume after limits* (off) and *background activity* (balanced) stay at T3's built-in defaults.
- **Fast writer/utility models:** `sourceControlWriterModelSelection` and `textGenerationModelSelection` use `claude-haiku-5-5` with `effort: low`.
- **Debugging & scripts UI:** `toolCallVisibility: "showAll"` and `threadDetailsItems.scripts: true` surface full tool traces and one-click `UI setup` / `Check` actions in the thread panel; `diffFilesCollapsed: true`, `diffIgnoreWhitespace: true`, `diffLayout: "stacked"` keep large diffs readable.
- **Runtime access convention:** Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## General Chat

- **Projectless threads:** Press `mod+alt+n` (`chat.newWithoutProject`) to start a general chat thread without spinning up a git worktree.
- **Chat ergonomics:** `chatWidth: "comfortable"`, `wordWrap: true`, `sendShortcut: "enter"`, `followUpBehavior: "steer"`, `composerRichTextEnabled: true`, `promptSuggestionsEnabled: false`, `threadGroupsEnabled: true`, and `mathRenderingEnabled: true` for clean LaTeX rendering.

## For Agents

When applying this setup on a new machine, **deep-merge** into the existing files in `~/.t3/userdata/` — **never overwrite**:

1. Fetch the files from `https://github.com/Ashur-D/.agents` (raw base: `https://raw.githubusercontent.com/Ashur-D/.agents/main/t3/`):
   - `t3/settings.json` → deep-merge into `~/.t3/userdata/settings.json`
   - `t3/client-settings.json` → deep-merge into `~/.t3/userdata/client-settings.json`
   - `t3/keybindings.json` → copy or merge into `~/.t3/userdata/keybindings.json` (preserve any local custom bindings)
   - `t3/themes/live-glass.json` → copy into `~/.t3/userdata/themes/live-glass.json`
2. **Always preserve existing machine-local keys**, especially:
   - `providerInstances` (local providers, API keys, tokens, credentials, binary/home paths)
   - `projectSettingsOverrides` and `projectScriptOverrides` (per-machine project IDs)
   - `favorites`, `providerModelPreferences`, `usageModelAliases`
   - `previousWorktreesDirectories`, `environmentIcon`, `voiceMicrophone`, `voiceMicrophones`, and `*_SetAt` / `onboardingCompletedAt` timestamps
3. **Map the writer-model provider ID:** `claudeAgent` in `sourceControlWriterModelSelection` and `textGenerationModelSelection` is the default Claude provider instance ID. If the target machine uses a different Claude `providerInstances` key, map `instanceId` to that local provider (or keep the machine's existing writer model if no Claude provider is configured).
4. Validate JSON before writing. **No restart is required** — T3 Code reloads `~/.t3/userdata/*.json` live.
5. **Do not** copy `t3/t3.json.template` into any repository as `t3.json` unless the user explicitly asks; when asked, strip all `//` comment lines so `t3.json` is valid strict JSON.
