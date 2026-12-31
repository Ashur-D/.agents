# 🚀 Universal AI Skills & Harness Setup (`~/.agents`)

Follows the `agentskills.io` (`~/.agents/skills`) standard for **Pi Coding Agent**, **OpenCode**, **Antigravity (`agy`)**, **T3 Code**, and **Claude Code**.

## 📦 Architecture

```text
~/.agents/
├── sync.sh              # Sync/apply local pi and agy configs
├── skills/              # Canonical skills (~/.agents/skills — auto-discovered natively)
└── configs/
    ├── agy/             # Antigravity userSettings (config.json)
    ├── pi/              # Pi settings
    └── t3/              # Portable T3 Code workflow settings, template & optional theme (deep-merge; see configs/t3/README.md)
```

## ⚡ Quick Start

```bash
git clone https://github.com/Ashur-D/.agents.git ~/.agents
~/.agents/sync.sh apply
```

## 🛠️ Syncing Settings

- `~/.agents/sync.sh sync` — Copy local `pi` and `agy` configs into `configs/`, then commit and push them with any new or changed skills. This repo is public, so check new skills first
- `~/.agents/sync.sh apply` — Copy `configs/pi/` and `configs/agy/` to your local paths, and link the Pi extras and Claude Code skills. For T3 Code, deep-merge `configs/t3/` (see `configs/t3/README.md`) so local providers, credentials, and project overrides are preserved

Machine-specific notes go in `skills/<name>/local.md`, which git ignores.

## 📚 Installed Skills & Sources

Skills remain flat under `skills/<name>/SKILL.md` for `agentskills.io` and harness compatibility, grouped here by upstream creator:

| Creator / Repo | Skills |
| :--- | :--- |
| **Custom** | `tech-ethics-writer`, `laptop-agents`, `laptop-agents-elaris`, `manage-threads` |
| [cursor/plugins](https://github.com/cursor/plugins/tree/main/pstack/skills) (`pstack`) | `teach`, `how`, `why`, `technical-writing`, `unslop` |
| [obra/superpowers](https://github.com/obra/superpowers/tree/main/skills) | `systematic-debugging`, `test-driven-development`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, `writing-skills` |
| [mattpocock/skills](https://github.com/mattpocock/skills/tree/main/skills) | `grilling`, `improve-codebase-architecture`, `triage` |
| [t3dotgg/tstack](https://github.com/t3dotgg/tstack/tree/main/skills) | `council`, `file-pr`, `modernize`, `leaving-pr-comments` |
| [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills) | `defuddle`, `json-canvas`, `knap`, `obsidian-bases`, `obsidian-cli`, `obsidian-markdown` |
| [affaan-m/ECC](https://github.com/affaan-m/ECC/tree/main/skills) | `search-first`, `security-review`, `cisco-ios-patterns`, `netmiko-ssh-automation`, `network-bgp-diagnostics`, `network-config-validation`, `network-interface-health`, `homelab-network-readiness`, `homelab-network-setup`, `homelab-vlan-segmentation` |
| [blader/humanizer](https://github.com/blader/humanizer) | `humanizer` |
| [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd/tree/main/skills/i-have-adhd) | `i-have-adhd` |
| [nykooi1/vibe-wise](https://github.com/nykooi1/vibe-wise) | `vibe-wise` |
| [janestreet/agent_skills](https://github.com/janestreet/agent_skills) | `socratic-tutor` |
