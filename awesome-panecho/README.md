# Awesome Panecho

> A curated list of everything around **[Panecho](https://github.com/xxshubhamxx/cmux-panecho)** — the privacy-hardened fork of [cmux](https://github.com/manaflow-ai/cmux), the native macOS terminal built for running multiple AI coding agents in parallel.

Panecho is a drop-in fork: same `cmux` CLI, same socket API. Telemetry, analytics, crash reports and auto-update are **off in every build**, and no setting turns them on. Most upstream cmux docs and skills below apply to Panecho. The exceptions are cmux Cloud, CodeRouter, Computer Use, and anything that needs a cmux account.

Contributions welcome. Open a pull request.

---

## Contents

- [Panecho (this fork)](#panecho-this-fork)
- [Install Panecho](#install-panecho)
- [Privacy](#privacy)
- [Upstream cmux — official](#upstream-cmux--official)
- [Docs in the CLI](#docs-in-the-cli)
- [Skills](#skills)
- [Supported AI agents](#supported-ai-agents)
- [Hooks & integrations](#hooks--integrations)
- [Browser automation](#browser-automation)
- [Configuration](#configuration)
- [Articles & write-ups](#articles--write-ups)
- [Videos & demos](#videos--demos)
- [Community](#community)
- [Companion tools](#companion-tools)
- [In this bundle](#in-this-bundle)

---

## Panecho (this fork)

- [GitHub: xxshubhamxx/cmux-panecho](https://github.com/xxshubhamxx/cmux-panecho) — the Panecho fork source
- [Latest release](https://github.com/xxshubhamxx/cmux-panecho/releases/latest) — `panecho-macos.zip` and `Panecho.dmg` for Apple Silicon, each with a `.sha256` file. Ad-hoc signed, **not** notarized by Apple
- [All releases](https://github.com/xxshubhamxx/cmux-panecho/releases) — app releases are tagged `panecho-v*`; `panecho-nightly` is a rolling prerelease (use its zip). The `ghosttykit-nosentry-*` entries are build inputs, not the app
- Identity: app `Panecho.app`, bundle id `io.panecho.app`, URL scheme `panecho`
- CLI: still `cmux` (drop-in compatible) — `cmux version` prints the Panecho release version, build number and commit

## Install Panecho

Use the install block in the [Panecho README](https://github.com/xxshubhamxx/cmux-panecho#install). It downloads the latest release, checks its SHA-256, removes the quarantine mark, and moves Panecho to Applications. There is no Homebrew cask.

- Requires macOS 14 or later on Apple Silicon.
- Panecho is not signed or notarized by Apple. Install it only if you trust the repository.
- Panecho does not update itself. Paste the same block to upgrade, then grant macOS permissions again.

## Privacy

The reason Panecho exists. Privacy mode is part of the build, and no setting turns it off.

- **Always off:** update checks (Sparkle is in the app but never starts), PostHog analytics and Sentry crash reports (SDKs not linked), account sign-in, cmux Cloud, Computer Use, phone pairing, feedback upload, remote-helper downloads, browser search suggestions, GitHub pull-request polling.
- **Egress guard:** blocks the app's own `URLSession.shared` and default-session requests to hosts that are not loopback. It is a safety net behind the checks in each feature.
- **Not covered by the guard:** browser pages, child processes (`ssh`, your shells), ephemeral sessions, WebSocket tasks, raw connections and automation webhooks. Privacy mode is not a network sandbox. Use a firewall outside the app if you need proof.
- **Check a build yourself:**

  ```bash
  APP=/Applications/Panecho.app   # change this if you installed it elsewhere
  # Telemetry endpoints: expect no output (takes up to a minute). An error message means that the check did not run
  /usr/bin/grep -rlaiE 'ingest\.[a-z]*\.?sentry\.io|[a-z]+\.i\.posthog\.com' "$APP"
  # Telemetry SDK files: expect no output
  find "$APP" \( -iname '*sentry*' -o -iname '*posthog*' \)
  # Update feed: expect "Does Not Exist"
  /usr/libexec/PlistBuddy -c 'Print :SUFeedURL' "$APP/Contents/Info.plist"
  ```

## Upstream cmux — official

Panecho is based on cmux; these upstream resources describe the shared engine and behavior.

- [cmux.com](https://cmux.com) — homepage
- [cmux.com/docs](https://cmux.com/docs) — getting started
- [cmux.com/docs/configuration](https://cmux.com/docs/configuration) — full `cmux.json` schema reference
- [cmux.com/docs/api](https://cmux.com/docs/api) — CLI and socket API reference
- [cmux.com/docs/notifications](https://cmux.com/docs/notifications) — notification system, OSC sequences, hooks
- [cmux.com/docs/ssh](https://cmux.com/docs/ssh) — SSH workspaces and browser routing (`cmux ssh` does not work in Panecho; use plain `ssh`)
- [cmux.com/docs/session-restore](https://cmux.com/docs/session-restore) — session restore, supported agents, resume commands
- [cmux.com/docs/skills](https://cmux.com/docs/skills) — skills system
- [cmux.com/docs/custom-commands](https://cmux.com/docs/custom-commands) — actions, layouts, surface definitions
- [GitHub: manaflow-ai/cmux](https://github.com/manaflow-ai/cmux) — upstream source repo
- [CHANGELOG.md](https://github.com/xxshubhamxx/cmux-panecho/blob/main/CHANGELOG.md) — upstream version history, as merged into Panecho. For Panecho's own changes, read the [release notes](https://github.com/xxshubhamxx/cmux-panecho/releases)
- [DeepWiki: manaflow-ai/cmux](https://deepwiki.com/manaflow-ai/cmux) — auto-generated architecture overview
- [CLI contract](https://github.com/xxshubhamxx/cmux-panecho/blob/main/docs/cli-contract.md) — command and socket behavior. `cmux capabilities --json` lists every socket method in your build

## Docs in the CLI

`cmux docs <topic>` prints the web page, raw GitHub files (with ready-to-run `curl` commands) and useful commands for a topic. The raw links match your installed release. The command needs no running app, socket or sign-in; you need the network only to fetch the pages. Run `cmux docs` for the topic list.

| Topic | What it covers | Try |
|---|---|---|
| `cmux docs api` | CLI/socket API, handle model, windows, workspaces, panes, surfaces | `cmux docs api` |
| `cmux docs browser` | Browser-panel automation and snapshot-driven web interaction | `cmux docs browser` |
| `cmux docs agents` | Agent hook integrations, Feed approvals, notifications, session restore | `cmux docs agents` |
| `cmux docs settings` | `cmux.json` locations, schema, reload flow | `cmux docs settings` |
| `cmux docs sidebars` | Vibe-coded custom SwiftUI-style sidebars in `~/.config/cmux/sidebars/` (beta) | `cmux docs sidebars` |
| `cmux docs dock` | Custom right-sidebar terminal controls from `.cmux/dock.json` or `~/.config/cmux/dock.json` | `cmux docs dock` |
| `cmux docs capture` | Screenshot or record a Panecho window, without Screen Recording permission | `cmux docs capture` |
| `cmux docs workflows` | Saved layouts and customization examples | `cmux docs workflows` |
| `cmux docs completion` | Shell completion for zsh, bash and fish | `cmux docs completion` |
| `cmux docs managed-policies` | Policies that an MDM can enforce on managed Macs | `cmux docs managed-policies` |
| `cmux docs shortcuts` | cmux-owned keyboard shortcuts and two-step chord syntax | `cmux docs shortcuts` |

## Skills

The first-party skills live in [`manaflow-ai/cmux-skills`](https://github.com/manaflow-ai/cmux-skills). They are written for upstream cmux. Most work in Panecho, because the CLI and socket are the same. Install them without the two cloud skills:

```bash
npx skills add manaflow-ai/cmux-skills --list        # look first, install nothing
npx skills add manaflow-ai/cmux-skills -g --all --exclude cmux-cloud,cmux-freestyle   # into every agent on this Mac, without prompts
```

> The fork's own [`skills/`](https://github.com/xxshubhamxx/cmux-panecho/blob/main/skills/README.md) folder has newer end-user skills that match the current release, next to contributor skills. Install those by name (`--skill cmux-settings`), not with `--all`.

For the Panecho privacy-mode rules the upstream skills don't cover, also install this bundle's drop-in skill ([`../skills/panecho`](../skills/panecho/SKILL.md)) — in Claude Code: `/plugin marketplace add xxshubhamxx/cmux-ai-agents-bundle` then `/plugin install panecho@panecho`.

| Skill | What it does | Panecho note |
|---|---|---|
| [`cmux-cli`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-cli/SKILL.md) | The `cmux` CLI: socket commands, workspaces, panes, surfaces, browser, hooks, feed, settings, automation. | Works inside a Panecho terminal, except its cloud and sign-in parts. |
| [`cmux-config`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-config/SKILL.md) | Edit `~/.config/cmux/cmux.json`: typed settings, customization (tab buttons, menus, actions, right sidebar), workspace groups. | Works, but its key list is older than the app, and key validation needs a cmux source checkout. Use `cmux config get`, `set` and `doctor`. |
| [`cmux-ref`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-ref/SKILL.md) | Interpret pasted workspace/pane/surface/window refs or UUIDs as explicit target context. | Works. |
| [`cmux-sidebar-builder`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-sidebar-builder/SKILL.md) | Build left-sidebar custom views via cmux's runtime SwiftUI-style interpreter. | Works, but it is older than the current feature. Read `cmux docs sidebars` first. |
| [`cmux-workspace`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-workspace/SKILL.md) | Work inside the current workspace: caller surface, panes, surfaces, tagged reloads, non-interfering automation. | Works. |
| [`cmux-browser`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-browser/SKILL.md) | Drive browser surfaces: snapshot refs, DOM actions, waits, screenshots, cookies, storage, tabs, downloads, console, errors. | Works. Page loads are normal network traffic. Ask the user before `cmux browser import`: in an agent session it copies login cookies without a dialog. Limit it with `--from` and `--domain`. |
| [`cmux-artifact`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-artifact/SKILL.md) | Build durable HTML walkthrough/evidence/demo artifacts and open them in the workspace. | Works. |
| [`cmux-freestyle`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-freestyle/SKILL.md) | Bring up cmux Cloud VMs on your own Freestyle account by minting a `FREESTYLE_SANDBOX_SNAPSHOT`. | **Does not work.** Panecho never connects to cmux Cloud. |
| [`cmux-cloud`](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-cloud/SKILL.md) | Use cmux Cloud machines through `cmux vm`: create, attach, run commands and agents, copy files, snapshot. | **Does not work.** `cmux vm …` says "Cloud Machines are temporarily unavailable". In Panecho this is permanent. Do not retry. |

## Supported AI agents

Panecho ships the same first-class session-restore + hook integration as cmux for these:

| Agent | Resume command | Hook feed |
|---|---|---|
| [Claude Code](https://code.claude.com/docs) | `claude --resume <id>` | `PermissionRequest` |
| [Codex](https://github.com/openai/codex) | `codex resume <id>` | `PreToolUse`, `PermissionRequest` |
| [Grok / Grok Build CLI](https://x.ai) | `grok -r <id>` | `PreToolUse` |
| [OpenCode](https://github.com/anomalyco/opencode) | `opencode --session <id>` | plugin event bus |
| [Pi](https://pi.dev) | `pi --session <id>` | `tool_execution_start`, `tool_execution_end` (telemetry) |
| [Amp](https://ampcode.com) | `amp threads continue <id>` | — |
| [Cursor CLI](https://cursor.com/cli) | `cursor-agent --resume <id>` | `beforeShellExecution` |
| [Gemini CLI](https://github.com/google-gemini/gemini-cli) | `gemini --resume <id>` | `PreToolUse` |
| [Antigravity CLI](https://antigravity.google/cli) | `agy --conversation <id>` | — |
| [Rovo Dev](https://www.atlassian.com/software/rovo-dev) | `acli rovodev run --restore <id>` | — |
| [Hermes Agent](https://hermes-agent.nousresearch.com) | `hermes --resume <id>` | pre/post tool, approval |
| [Copilot CLI](https://github.com/github/copilot-cli) | `copilot --resume <id>` | `preToolUse` |
| [CodeBuddy](https://www.codebuddy.ai/cli) | `codebuddy --resume <id>` | `PreToolUse` |
| [Factory (droid)](https://factory.com) | `droid --resume <id>` | `PreToolUse` |
| [Qoder](https://qoder.com) | `qodercli --resume <id>` | `PreToolUse` |
| [OMP (oh-my-pi)](https://github.com/can1357/oh-my-pi) | `omp --session <id>` | — |
| Campfire | `campfire --session <id>` | — |
| [Kiro CLI](https://kiro.dev/cli/) | `kiro-cli chat --resume-id <id>` | `preToolUse`, `postToolUse` (only with `--agent cmux`) |
| [Kimi Code](https://github.com/MoonshotAI/kimi-code) | `kimi --resume <id>` | `PreToolUse`, `PostToolUse` |
| Muse Code | `muse resume <id>` | — |

Claude Code, Codex, Grok, Pi, Amp, Hermes Agent, Antigravity and Muse get their hooks automatically when you start them in a Panecho terminal. For the others, run `cmux hooks setup <agent>`. Do not run setup for Codex, and do not run it without an agent name: installed Codex hooks replace the automatic ones, and that Codex stops receiving agent messages. The full matrix is in [agent-hooks.md](https://github.com/xxshubhamxx/cmux-panecho/blob/main/docs/agent-hooks.md).

## Hooks & integrations

- [Official OSC 9 / 99 / 777 notification protocol](https://cmux.com/docs/notifications)
- [cmux notify CLI](https://cmux.com/docs/api) — `cmux notify --title "..." --body "..."`
- [Claude Code hook example](https://cmux.com/docs/notifications#claude-code-hooks)
- [`../skills/panecho/`](../skills/panecho/SKILL.md) — drop-in skill that wires any agent into Panecho (install via `/plugin marketplace add xxshubhamxx/cmux-ai-agents-bundle`)

## Browser automation

Panecho includes the same embedded WKWebView browser with a scriptable API (ported from agent-browser).

- [Browser commands reference](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-browser/references/commands.md)
- [Browser skill](https://github.com/manaflow-ai/cmux-skills/blob/main/skills/cmux-browser/SKILL.md)
- Known WKWebView limits (return `not_supported`): trace recording, screencast, network interception and request logs, raw mouse/keyboard/touch input. Viewport size, geolocation and offline mode work.
- Privacy note: WKWebView page loads are **not** gated by the egress guard — browser surfaces reach the network normally.

## Configuration

- [cmux.json schema](https://raw.githubusercontent.com/xxshubhamxx/cmux-panecho/main/web/data/cmux.schema.json) (latest). For the schema that matches your build, run `cmux docs settings`.
- Config locations:
  - `~/.config/cmux/cmux.json` (canonical — path keeps the `cmux` name for drop-in compatibility)
  - `~/.config/ghostty/config` (terminal rendering, font, theme)
  - `.cmux/cmux.json` (project-local override)
- Reload without restart: `cmux reload-config` or `⌘⇧,`

## Articles & write-ups

These cover upstream cmux; the mechanics apply to Panecho.

- [Teaching Coding Agents to Drive cmux](https://www.bounds.dev/posts/teaching-claude-code-to-drive-cmux/) — Jesse Bounds
- [cmux: the terminal built for AI coding agents](https://dev.to/neuraldownload/cmux-the-terminal-built-for-ai-coding-agents-3l7h) — DEV.to overview
- [cmux: native macOS terminal for parallel AI coding agents](https://dev.to/arshtechpro/cmux-the-native-macos-terminal-built-for-running-ai-coding-agents-in-parallel-52il) — DEV.to technical guide
- [HN: Teaching Coding Agents to Drive Cmux](https://news.ycombinator.com/item?id=47258502) — discussion thread

## Videos & demos

- [David Ondrej — cmux walkthrough](https://www.youtube.com/watch?v=8jDXI4_rJOE) — video about upstream cmux
- *Open a PR to add Panecho-specific demos*

## Community

- [Panecho pull requests](https://github.com/xxshubhamxx/cmux-panecho/pulls) — propose fixes to the fork (GitHub Issues is off)
- [Upstream cmux Discussions](https://github.com/manaflow-ai/cmux/discussions)
- [Upstream cmux Issues](https://github.com/manaflow-ai/cmux/issues)

## Companion tools

Useful next to Panecho:

- [Ghostty](https://ghostty.org) — the rendering engine cmux/Panecho is built on (use its config for fonts/theme)
- [Claude Code](https://code.claude.com/docs) — Anthropic's terminal agent
- [Codex CLI](https://github.com/openai/codex) — OpenAI's terminal agent
- [Hermes Agent](https://hermes-agent.nousresearch.com) — open-source agent runtime with cmux integration
- [npx skills](https://www.npmjs.com/package/skills) — Vercel's skills installer
- [tmux](https://github.com/tmux/tmux) — the OG terminal multiplexer (cmux is the GUI-native take)

## In this bundle

- **Claude Code plugin marketplace** — this repo *is* a marketplace. Add it once, then install the skill:
  ```
  /plugin marketplace add xxshubhamxx/cmux-ai-agents-bundle
  /plugin install panecho@panecho
  ```
- [`../skills/panecho/`](../skills/panecho/SKILL.md) — drop-in skill that teaches any agent to drive Panecho (with privacy-mode rules)
- [`../panecho-recipes/`](../panecho-recipes) — 23 copy-paste socket-API + CLI snippets

---

Adapted for Panecho from the original Awesome cmux list. PRs welcome.
