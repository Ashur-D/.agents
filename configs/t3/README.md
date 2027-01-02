# T3 Code Settings

Ash's T3 Code setup, for coding projects and general chat. No logins, AI providers, or machine-specific settings are included.

| File | What it is | Goes in `~/.t3/userdata/` as |
| --- | --- | --- |
| `settings.json` | Server settings: worktrees, git, cleanup, theme | `settings.json` |
| `client-settings.json` | App settings: fonts, notifications, thread details | `client-settings.json` |
| `themes/` | Live Glass (Pollen), a snapshot of the theme that Pollen generates on Ash's PC | `themes/` |
| `t3.json.template` | Starter `t3.json` for a new project, with example commands to replace | not installed |

## Setting Up a New PC

1. Ask an agent to follow [For Agents](#for-agents) below.
2. Sign in to your AI providers (see [Multiple Accounts](#multiple-accounts) if adding more than one Claude or Google account).
3. Install the `Maple Mono` font, or T3 uses its normal one.
4. For each project with its own `t3.json`, click **Settings → Projects → (project) → Actions → Import scripts** once.

## Multiple Accounts

Do **not** route consumer OAuth subscriptions (Claude Pro/Max or Google Antigravity) through third-party proxies like CLIProxyAPI—both Anthropic and Google treat that as a Terms of Service violation and enforce automated bans (Google suspends Antigravity / Gemini CLI access only, not Gmail or Drive). If you need a proxy or router, use pay-as-you-go API keys (Anthropic Console, Google AI Studio, or Vertex AI).

### Claude Code (`CLAUDE_CONFIG_DIR`)

Keep your default account in `~/.claude` and isolate each extra account in its own directory. Always set `CLAUDE_CONFIG_DIR` instead of changing `HOME`, so system keychain paths stay intact.

1. Create and log in to the second directory:
   ```bash
   mkdir -m 700 -p ~/.claude-2
   CLAUDE_CONFIG_DIR="$HOME/.claude-2" claude auth login
   ```
   Make sure your browser is signed in to the right `claude.ai` account (or use an incognito window) when the OAuth page opens.
2. Verify both accounts:
   ```bash
   claude auth status
   CLAUDE_CONFIG_DIR="$HOME/.claude-2" claude auth status
   ```
3. In T3 Code, go to **Settings → Providers → Add provider → Claude Code**.
4. **Set Config folder explicitly** to the full path (e.g., `/home/<user>/.claude-2`). Leave the primary provider's Config folder empty so it uses `~/.claude`.
   - If you leave the second provider's Config folder blank, T3 Code silently falls back to `~/.claude` and shows the first account's quota and usage.
5. Check limits in T3 Code with **Usage** (`mod+u`) → **`L`**, or `/usage-limits` in chat. You can also check in the terminal with `/usage` or at `claude.ai/settings/usage`.
6. Optional shell aliases (e.g. in `~/.bashrc`):
   ```bash
   alias claude1='CLAUDE_CONFIG_DIR="$HOME/.claude" claude'
   alias claude2='CLAUDE_CONFIG_DIR="$HOME/.claude-2" claude'
   ```

Threads are scoped to their config directory: existing threads can only switch between Claude instances that share the same Config folder.

### Google / Antigravity

1. In T3 Code, go to **Settings → Providers → Add provider → Antigravity** and sign in to the second Google account.
2. After adding it, double-check that the second instance actually shows the second Google account and its own quota (some T3 Code builds have had bugs where multiple Antigravity instances share the same credential/data directory).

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

Actions imported from a project's `t3.json` are locked too, such as a project's setup and check commands.

## Other Settings

- **Small jobs:** Gemini Helium on low thinking is the general writing model. Claude Haiku 5.5 on low effort writes commit and PR text.
- **Chat:** thread groups on, prompt suggestions off, math rendering on. `mod+alt+n` starts a chat without a project or worktree.
- **Look:** Live Glass (Pollen) in dark mode, with `Maple Mono` for the interface and code. The theme hides the back and forward arrows; `mod+[` and `mod+]` still work. The environment label is off.
- **Thread details:** also show git actions, agent tasks, usage limits, context window, and machine load.
- **Notifications:** silent, only when needed.
- **Sharing:** guest links on.
- **Beta:** T3 Captains and background compaction. Workflows and thread pop-out windows are off.
- **Left off on purpose:** `deleteOldToolCalls`, which permanently deletes old tool calls and reasoning, and `enableDeviceSupport` and `enableAgentDeviceAccess`, which let agents control phone simulators and emulators.

## Projects with Their Own `t3.json`

A project can keep a `t3.json` in its repo to choose how submodules are handled and to provide actions, such as a setup command for new worktrees. For example, it can skip a large submodule and provide `Setup` and `Check`.

- Submodule handling applies automatically. Actions must be imported once per PC.
- T3 skips the setup action when an agent below Full access creates the worktree. It still runs when you open the thread yourself, including in Claude Auto.
- To add one to a new project, start from `t3.json.template`.

## Agent Access

Use **Auto** access for Claude threads, and **Full access** only for Neon inside an isolated worktree.

## For Agents

Merge into the existing files. **Never overwrite a file or silently replace a value that is already set.** Add missing keys, then list every value that differs and ask before changing any. Expect many differences in `client-settings.json`, because T3 saves its defaults there.

1. Get the files from `configs/t3/` in `https://github.com/Ashur-D/.agents`.
2. Copy `themes/*.json`. Ask before replacing a theme that differs, since Pollen may have generated newer colors.
3. Deep-merge `settings.json`. T3 picks it up without a restart.
   - `antigravity` in `textGenerationModelSelection` and `claudeAgent` in `sourceControlWriterModelSelection` are the default Antigravity and Claude provider IDs. If this machine uses other IDs, use those. If it lacks a provider, keep its current model for that setting.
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

- **`settings.json`:** `worktreeSubmodules` (blocks each repo's own choice), `deleteOldToolCalls`, `enableDeviceSupport`, `enableAgentDeviceAccess`, `idleCompaction` (redundant), `githubStarPromptDismissed`
- **`client-settings.json`:** keys from PRs #2–#3 that are not in the current file
- **`keybindings.json`:** the full default list, if it was copied from an older version
