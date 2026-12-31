# T3 Code Settings

Portable T3 Code workflow setup for both **Elaris coding** and **general chatting** — without overriding your own theme, fonts, or local providers.

## What's in This Folder

- `settings.json` — Core server workflow preferences (`~/.t3/userdata/settings.json`) with all secrets, credentials, provider instances, local paths, machine/environment IDs, per-project overrides, and personal theme/sharing flags stripped.
- `client-settings.json` — Core client workflow preferences (`~/.t3/userdata/client-settings.json`) with machine-specific state (window bounds, microphone device IDs, timestamps, provider-specific model lists), personal theme/font/layout taste, and warning-skip flags removed.
- `themes/live-glass.json` — Optional custom dark theme (see **Ash's Look (Optional)** below).
- `t3.json.template` — Per-repo `t3.json` template mirroring Elaris's worktree setup (`worktreeSubmodules: "none"`, `UI setup`, `Check`).

> `desktop-settings.json` is omitted because it only stores machine-local window bounds.

## Elaris / Coding

- **Worktree-first workflow:** `defaultThreadEnvMode: "worktree"`, `fastWorktreeCheckout: true`, `defaultAutoPull: true`. `worktreeSubmodules` is intentionally left unset globally because T3's precedence is `project override` → `settings.json` → `t3.json` → `defaults` — leaving it unset lets each repo's `t3.json` (such as Elaris's `"none"`) take effect.
- **Git & PR defaults:** `branchNamingMode: "semantic"`, `pullRequestMergeMethod: "squash"`, `removeAgentCreditsOnMerge: true`.
- **Cleanup & resource hygiene:** `storageCleanup` prunes worktrees after 14 days and on merge/delete/unchanged (keeping uncommitted changes), `deleteOldToolCalls: true`, `idleCompaction: "onReturn"`. *Resume after limits* (off) and *background activity* (balanced) stay at T3's built-in defaults.
- **Fast writer/utility models:** `sourceControlWriterModelSelection` and `textGenerationModelSelection` use `claude-haiku-5-5` with `effort: low`.
- **Debugging & scripts UI:** `toolCallVisibility: "showAll"` and `threadDetailsItems.scripts: true` surface full tool traces and one-click `UI setup` / `Check` actions in the thread panel; `diffFilesCollapsed: true` and `diffLayout: "stacked"` keep large diffs readable.
- **Runtime access convention:** Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## General Chat

- **Projectless threads:** Press `mod+alt+n` (`chat.newWithoutProject`) to start a general chat thread without spinning up a git worktree.
- **Chat ergonomics:** `wordWrap: true`, `sendShortcut: "enter"`, `followUpBehavior: "steer"`, `composerRichTextEnabled: true`, `promptSuggestionsEnabled: false`, `threadGroupsEnabled: true`, and `mathRenderingEnabled: true` for clean LaTeX rendering.

## Ash's Look (Optional)

Kept separate from the core files so peers keep their own theme, fonts, and layout when merging. If you also want Ash's visual setup:

1. Copy `configs/t3/themes/live-glass.json` to `~/.t3/userdata/themes/live-glass.json`.
2. Merge into `~/.t3/userdata/settings.json`:
   ```json
   {
     "defaultTheme": "live-glass",
     "defaultAppearance": "dark"
   }
   ```
3. Merge into `~/.t3/userdata/client-settings.json` (uses `Maple Mono` if installed):
   ```json
   {
     "chatWidth": "comfortable",
     "diffColorScheme": "red-green",
     "appearanceContrast": 100,
     "glassOpacity": 80,
     "panelAnimationDurationMs": 0,
     "fontFamilyCode": "Maple Mono",
     "fontFamilySans": "Maple Mono",
     "fontSizeInterface": 16,
     "fontSizePrompt": 14,
     "fontSizeCode": 13,
     "fontSizeTerminal": 12,
     "fontSmoothing": true
   }
   ```

## For Agents

When applying this setup on a new machine, **deep-merge** into the existing files in `~/.t3/userdata/` — **never overwrite**:

1. Fetch the workflow files from `https://github.com/Ashur-D/.agents` (raw base: `https://raw.githubusercontent.com/Ashur-D/.agents/main/configs/t3/`):
   - `configs/t3/settings.json` → deep-merge into `~/.t3/userdata/settings.json`
   - `configs/t3/client-settings.json` → deep-merge into `~/.t3/userdata/client-settings.json` (desktop app only; skip on headless/web-only servers)
   - Only apply **Ash's Look (Optional)** (`configs/t3/themes/live-glass.json` + the theme/font/layout snippet above) if the user asks for it.
2. **Always preserve existing machine-local keys**, especially:
   - `providerInstances` (local providers, API keys, tokens, credentials, binary/home paths)
   - `projectSettingsOverrides` and `projectScriptOverrides` (per-machine project IDs)
   - `favorites`, `providerModelPreferences`, `usageModelAliases`
   - `previousWorktreesDirectories`, `environmentIcon`, `voiceMicrophone`, `voiceMicrophones`, and `*_SetAt` / `onboardingCompletedAt` timestamps
3. **Map the writer-model provider ID:** `claudeAgent` in `sourceControlWriterModelSelection` and `textGenerationModelSelection` is the default Claude provider instance ID. If the target machine uses a different Claude `providerInstances` key, map `instanceId` to that local provider (or keep the machine's existing writer model if no Claude provider is configured).
4. Validate JSON before writing. Server `settings.json` reloads live (no server restart needed); desktop `client-settings.json` may need a UI reload or desktop app restart to pick up changes.
5. **Do not** copy `configs/t3/t3.json.template` into any repository as `t3.json` unless the user explicitly asks; when asked, strip all `//` comment lines so `t3.json` is valid strict JSON.
