# Panecho AI Agents Bundle

Free, MIT-licensed kit for developers who run multiple AI coding agents inside **[Panecho](https://github.com/xxshubhamxx/cmux-panecho)** — the privacy-hardened fork of [cmux](https://github.com/manaflow-ai/cmux), the native macOS terminal built for parallel AI workflows.

If you have ever opened five Panecho workspaces, lost track of which agent owns which surface, and accidentally stolen focus from the user three times in one minute, this bundle is for you.

> **What is Panecho?** A fork of cmux without telemetry, analytics, crash reports, update checks, account sign-in or cloud features. They are removed or blocked when the app is built, so no setting turns them on. An egress guard also blocks the app's own shared and default `URLSession` requests to hosts that are not loopback. Same `cmux` commands, same socket API.

---

## What's inside

| Path | What it is |
|---|---|
| [`.claude-plugin/`](./.claude-plugin) | Plugin + marketplace manifests. This repo **is** a Claude Code marketplace — `/plugin marketplace add` reads these. |
| [`skills/panecho/`](./skills/panecho) | The installable **Panecho skill** — teaches Claude Code (or any agent) to drive Panecho from the CLI or socket: workspaces, panes, surfaces, browser automation, notifications, sidebar metadata, the non-disruptive focus rules, and the privacy-mode caveats agents need to know. |
| [`awesome-panecho/`](./awesome-panecho) | Curated index of every Panecho + upstream cmux resource — releases, docs, skills, agents. The bookmark you keep open. |
| [`panecho-recipes/`](./panecho-recipes) | 23 numbered, copy-paste recipes (CLI + Python + Bash) for the socket API: notify-on-build-fail, flash-on-test-pass, screenshot a browser surface, run three agents on one PR, and more. |

> Panecho has the same `cmux` commands as upstream, so the recipes here also work in cmux: `cmux identify`, `cmux new-pane`, the `CMUX_*` env vars, the JSON-RPC socket. The app, bundle id (`io.panecho.app`) and URL scheme (`panecho`) have their own names. Cloud and sign-in commands exist but do not work.

---

## Set up in Claude Code

This repo is a Claude Code **plugin marketplace**, so installing the skill is two commands inside Claude Code:

```text
/plugin marketplace add xxshubhamxx/cmux-ai-agents-bundle
/plugin install panecho@panecho
```

Done. Claude Code loads the `panecho` skill and **auto-activates** it whenever you mention Panecho or cmux, or ask Claude to drive terminal layout, browser panes, notifications, or sidebar status. Verify and manage it with:

```text
/plugin                       # the panecho plugin shows as enabled
```

To get updates, run these in your shell. Then run `/reload-plugins` in Claude Code, or start a new session:

```bash
claude plugin marketplace update panecho
claude plugin update panecho@panecho
```

### Alternatives (no plugin)

Prefer to wire the skill in by hand, or use another agent? The skill is a single self-contained file at [`skills/panecho/SKILL.md`](./skills/panecho/SKILL.md).

```bash
git clone https://github.com/xxshubhamxx/cmux-ai-agents-bundle.git

# Personal skill — available in every project:
mkdir -p ~/.claude/skills/panecho
cp cmux-ai-agents-bundle/skills/panecho/SKILL.md ~/.claude/skills/panecho/SKILL.md

# OR project skill — commit it so your whole team gets it:
mkdir -p .claude/skills/panecho
cp cmux-ai-agents-bundle/skills/panecho/SKILL.md .claude/skills/panecho/SKILL.md
```

Other agents that read a `skills/` directory (Hermes, etc.): drop `skills/panecho/SKILL.md` into their skills folder.

Most first-party cmux skills also work in Panecho. The two cloud skills do not, so skip them:

```bash
# installs into every agent on this Mac, without prompts
npx skills add manaflow-ai/cmux-skills -g --all --exclude cmux-cloud,cmux-freestyle
```

This bundle's skill adds the privacy-mode rules that the upstream skills do not cover.

> Claude Code picks up a hand-added skill in the current session. If it does not appear, run `/reload-skills`. Other agents may need a restart.

---

## Install Panecho itself

Use the install block in the [Panecho README](https://github.com/xxshubhamxx/cmux-panecho#install). It downloads the latest release, checks its SHA-256, removes the quarantine mark, and moves Panecho to Applications. There is no Homebrew cask.

> **Panecho is not signed or notarized by Apple.** Apple has not checked this app, and macOS cannot confirm who built it. Install it only if you trust the repository. You can also [build it from source](https://github.com/xxshubhamxx/cmux-panecho/blob/main/docs/panecho-build-and-verify.md).

- **Requirements:** macOS 14 or later on Apple Silicon. Intel Macs are not supported.
- **Upgrade:** Panecho does not update itself. Quit it and paste the same block again. Your settings and saved sessions stay. macOS ties permissions to one exact build, so grant Full Disk Access, Accessibility and the others again after each upgrade.
- **CLI:** `cmux` already works in Panecho terminals. For other terminals, press ⌘⇧P in Panecho and run **Shell Command: Install 'cmux' in PATH**.

---

## Why this exists

cmux is powerful but the docs are deep — 500+ socket methods, a sidebar metadata system, an embedded WKWebView browser, 100+ keyboard shortcuts, and a set of non-obvious "don't steal the user's focus" rules you only learn by breaking them.

Panecho adds one more thing agents must respect: **privacy mode changes what commands do.** Update checks, analytics, crash reports, sign-in and cloud calls never run. Some of these commands fail with an unclear error, and some fail quietly. The skill lists them, with the text you will see.

This repo collapses all of that into:

- one skill your agents can actually load (one command via the plugin marketplace),
- one recipes folder you can `grep` into,
- one awesome-list to find everything else.

Stars and PRs welcome.

---

## Privacy mode — what agents should expect

Panecho's privacy mode is **always on**. It is a build option, not a setting. In practice:

- **Off:** update checks (Sparkle), analytics (PostHog), crash reports (Sentry), account sign-in, cloud VMs, phone pairing, feedback upload and remote-helper downloads.
- **Errors can mislead.** Most blocked commands do not say "privacy mode". For example, `cmux vm ls` says `Cloud Machines are temporarily unavailable.`, and `cmux auth login` reports a timeout and exits with code 0. Do not retry, and do not try to sign in.
- **Still works:** browser tabs, plain `ssh` in a terminal (not `cmux ssh`), local socket control, and everything that runs in your terminals.
- **Not a network sandbox.** The egress guard does not cover browser pages, child processes, ephemeral sessions, WebSocket tasks, raw connections or automation webhooks. If you need proof that nothing leaves the Mac, use a firewall outside the app.

See [`skills/panecho/SKILL.md`](./skills/panecho/SKILL.md#privacy-mode--what-changes) for the agent-facing version of these rules.

---

## License

MIT. Use it, fork it, ship it inside your own tools. A link back is appreciated, not required.

## Credits

Adapted for **Panecho** (privacy fork) from the original **cmux AI Agents Bundle** built by [pawel-cell](https://github.com/pawel-cell) for [David Ondrej](https://www.youtube.com/@davidondrej). cmux is built by [Manaflow](https://manaflow.com); Panecho is an independent privacy-hardened fork. This repo is unaffiliated with Manaflow, David Ondrej, or pawel-cell — a community companion kit that preserves the original's MIT terms and attribution.
