# T3 Code Settings

Ash's T3 Code setup, for coding projects and general chat. No logins, AI providers, or machine-specific settings are included.

| File | What it is | Goes in `~/.t3/userdata/` as |
| --- | --- | --- |
| `settings.json` | Server settings: worktrees, git, cleanup, theme | `settings.json` |
| `client-settings.json` | App settings: fonts, notifications, thread details | `client-settings.json` |
| `themes/` | Live Glass (green, the default), plus Dusk, Ocean, Violet, Rose, and Mono | `themes/` |
| `t3.json.template` | Starter `t3.json` for a new project, using Elaris's as the example | not installed |

## Setting Up a New PC

1. Ask an agent to follow [For Agents](#for-agents) below.
2. Sign in to your AI providers.
3. Install the `Maple Mono` font, or T3 uses its normal one.
4. For each project with its own `t3.json`, such as Elaris, click **Settings → Projects → (project) → Actions → Import scripts** once.

## Locked Settings

**Agents: do not change or remove these, here or in a live `settings.json`, unless Ash names the setting and asks for that change.** Requests like "clean up", "simplify", "sync", or "remove defaults" do not count. If a live value differs, report it and ask which one to keep.

| Setting | Value | What it does |
| --- | --- | --- |
| `defaultThreadEnvMode` | `"worktree"` | Every project thread gets its own worktree, whatever the repo's `t3.json` says |
| `fastWorktreeCheckout` | `true` | Prepares the worktree while you type (on macOS, clones a cached checkout) |
| `defaultAutoPull` | `true` | Pulls automatically |
| `storageCleanup` | 14 days, on merge, on delete, when unchanged | Removes old worktrees. Keeps uncommitted changes, but not gitignored files such as `.env` |
| `branchNamingMode` | `"semantic"` | Readable branch names |
| `pullRequestMergeMethod` | `"squash"` | Squash merges |
| `removeAgentCreditsOnMerge` | `true` | Strips AI credit when merging |
| `worktreeSubmodules` | leave unset | A value here would override each repo's `t3.json` |

Actions imported from a project's `t3.json` are locked too, such as `UI setup` and `Check` in Elaris.

## Other Settings

- **Small jobs:** Claude Haiku 5.5 on low effort writes commit and PR text.
- **Chat:** thread groups on, prompt suggestions off, math rendering on. `mod+alt+n` starts a chat without a project or worktree.
- **Look:** Live Glass in dark mode, with `Maple Mono` for the interface and code. The other colors are in **Settings → Appearance**. These themes hide the back and forward arrows; `mod+[` and `mod+]` still work. The environment label is off.
- **Thread details:** also show git actions, agent tasks, usage limits, context window, and machine load.
- **Notifications:** silent, only when needed.
- **Sharing:** guest links on.
- **Beta:** workflows (from `~/.t3/workflows/`), background compaction, and thread pop-out windows.
- **Left off on purpose:** `deleteOldToolCalls`, which permanently deletes old tool calls and reasoning, and `enableDeviceSupport` and `enableAgentDeviceAccess`, which let agents control phone simulators and emulators.

## Projects with Their Own `t3.json`

A project can keep a `t3.json` in its repo to choose how submodules are handled and to provide actions, such as a setup command for new worktrees. For example, Elaris's skips the Ladybird submodule and provides `UI setup` and `Check`.

- Submodule handling applies automatically. Actions must be imported once per PC.
- T3 skips the setup action when an agent below Full access creates the worktree. It still runs when you open the thread yourself, including in Claude Auto.
- To add one to a new project, start from `t3.json.template`.

## Agent Access

Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## For Agents

Merge into the existing files. **Never overwrite a file or silently replace a value that is already set.** Add missing keys, then list every value that differs and ask before changing any. Expect many differences in `client-settings.json`, because T3 saves its defaults there.

1. Get the files from `configs/t3/` in `https://github.com/Ashur-D/.agents`.
2. Copy `themes/*.json`. Ask before replacing a theme that differs.
3. Deep-merge `settings.json`. T3 picks it up without a restart.
   - `claudeAgent` in `textGenerationModelSelection` is the default Claude provider ID. If this machine uses another ID, use that. If it has no Claude provider, keep its current model.
   - Mention what `storageCleanup` does to gitignored files before applying it.
4. Have the user quit the T3 desktop app, deep-merge `client-settings.json`, then reopen it. A running app overwrites edits to this file.
5. Check that both files are valid JSON.

**If the user is not Ash,** ask before applying `removeAgentCreditsOnMerge` or anything under **Other Settings**.

**Never touch these machine-specific keys:**

- `providerInstances` (logins, API keys, paths)
- `projectSettingsOverrides`, `projectScriptOverrides`
- `favorites`, `providerModelPreferences`, `usageModelAliases`
- `previousWorktreesDirectories`, `environmentIcon`, `voiceMicrophone`, `voiceMicrophones`
- `projectSettingsFolded`, `providerDisplayNamesMigrated`, `onboardingCompletedAt`, and keys ending in `SetAt`

**Do not** add `t3.json.template` to a repo as `t3.json` unless the user asks.

### Leftovers from Older Versions

Merging never removes keys, so a PC set up from PRs #2–#8 may still have old ones. Offer to remove these, and do not delete them silently:

- **`settings.json`:** `worktreeSubmodules` (blocks each repo's own choice), `deleteOldToolCalls`, `enableDeviceSupport`, `enableAgentDeviceAccess`, `sourceControlWriterModelSelection` and `idleCompaction` (both redundant), `githubStarPromptDismissed`
- **`client-settings.json`:** keys from PRs #2–#3 that are not in the current file
- **`keybindings.json`:** the full default list, if it was copied from an older version
