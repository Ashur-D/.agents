# T3 Code Settings

Portable T3 Code workflow setup for both **Elaris coding** and **general chatting** — without overriding your own theme, fonts, or local providers.

## What's in This Folder

- `settings.json` — Minimal server workflow preferences (`~/.t3/userdata/settings.json`) with all secrets, credentials, provider instances, local paths, machine/environment IDs, per-project overrides, internal flags, and personal theme/device toggles stripped.
- `client-settings.json` — Minimal desktop client override (`~/.t3/userdata/client-settings.json`): only `mathRenderingEnabled: true`, since the rest of Ash's workflow matches T3's built-in defaults.
- `themes/live-glass.json` — Optional custom dark theme (see **Ash's Look (Optional)** below).
- `t3.json.template` — Per-repo `t3.json` starter template (modeled on Ash's Elaris setup: `worktreeSubmodules: "none"`, `UI setup`, `Check`).

> `desktop-settings.json` is omitted because it only stores machine-local window bounds.

## Elaris / Coding

- **Worktree-first workflow:** `defaultThreadEnvMode: "worktree"`, `fastWorktreeCheckout: true`, `defaultAutoPull: true`. Note that setting `defaultThreadEnvMode: "worktree"` globally intentionally overrides any repo's `t3.json` so all project threads use worktrees.
- **Submodules & Elaris `t3.json`:** `worktreeSubmodules` is intentionally left unset in `settings.json` because T3's precedence is `project override` → `settings.json` → `t3.json` → `defaults`. Note that **Elaris upstream does not have a committed `t3.json` yet**, so until one is added, peers will get T3's `recursive` submodule default unless they set a per-project override or use `configs/t3/t3.json.template`.
- **Git & PR defaults:** `branchNamingMode: "semantic"`, `pullRequestMergeMethod: "squash"`, `removeAgentCreditsOnMerge: true` (opt-out if you prefer keeping AI co-author lines).
- **Cleanup & resource hygiene:** `storageCleanup` prunes worktrees after 14 days and on merge/delete/unchanged (keeps uncommitted changes, though gitignored files like local `.env` are only protected if `worktreeKeepWhen` is `"any-local-files"`). `idleCompaction: "onReturn"`. *Resume after limits* (off) and *background activity* (balanced) stay at T3's built-in defaults.
- **Optional Labs DB cleanup:** `deleteOldToolCalls: true` is intentionally omitted from `settings.json` because it permanently deletes old tool calls/reasoning (2d for idle subagents, 30d for other threads once the DB exceeds 1 GiB). Enable it manually in Settings → Labs if you want it.
- **Fast utility/writer model:** `textGenerationModelSelection` uses `claude-haiku-5-5` with `effort: low` (which the git/PR writer inherits automatically).
- **Runtime access convention:** Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## General Chat

- **Projectless threads:** Press `mod+alt+n` (`chat.newWithoutProject`) to start a general chat thread without spinning up a git worktree.
- **Chat ergonomics:** `promptSuggestionsEnabled: false`, `threadGroupsEnabled: true`, and `mathRenderingEnabled: true` for clean LaTeX rendering (everything else — `wordWrap`, `Enter` to send, `steer` follow-ups, `toolCallVisibility: "showAll"` — already uses T3's defaults).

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
     "fontFamilyCode": "Maple Mono",
     "fontFamilySans": "Maple Mono"
   }
   ```

## For Agents

When applying this setup on a new or existing machine, **deep-merge** into the existing files in `~/.t3/userdata/` — **never overwrite**:

1. Fetch the workflow files from `https://github.com/Ashur-D/.agents` (raw base: `https://raw.githubusercontent.com/Ashur-D/.agents/main/configs/t3/`):
   - `configs/t3/settings.json` → deep-merge into `~/.t3/userdata/settings.json`
   - `configs/t3/client-settings.json` → deep-merge into `~/.t3/userdata/client-settings.json` (**desktop app only**; skip on headless/web-only servers, and **quit the T3 desktop app before editing** so it doesn't overwrite your merge)
   - Only apply **Ash's Look (Optional)** (`configs/t3/themes/live-glass.json` + the theme/font snippet above) if the user asks for it.
2. **Always preserve existing machine-local keys**, especially:
   - `providerInstances` (local providers, API keys, tokens, credentials, binary/home paths)
   - `projectSettingsOverrides` and `projectScriptOverrides` (per-machine project IDs)
   - `favorites`, `providerModelPreferences`, `usageModelAliases`
   - `previousWorktreesDirectories`, `environmentIcon`, `voiceMicrophone`, `voiceMicrophones`, and `*_SetAt` / `onboardingCompletedAt` timestamps
3. **Map the utility-model provider ID:** `claudeAgent` in `textGenerationModelSelection` is the default Claude provider instance ID. If the target machine uses a different Claude `providerInstances` key, map `instanceId` to that local provider (or keep the machine's existing utility model if no Claude provider is configured).
4. **Existing installations:** Review `storageCleanup` (if you keep gitignored files in worktrees) and `removeAgentCreditsOnMerge` (personal attribution preference) before merging.
5. Validate JSON before writing. Server `settings.json` reloads live (no server restart needed); desktop `client-settings.json` is read on launch.
6. **Do not** copy `configs/t3/t3.json.template` into any repository as `t3.json` unless the user explicitly asks.
