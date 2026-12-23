# bkuberek/homebrew-tap

Homebrew formulae and casks for projects by Bastian Kuberek. Each project's release workflow publishes its entry here automatically; nothing in this repository is edited by hand except this README.

## Tools

| Tool | Type | Description | Install |
|---|---|---|---|
| [codeatc](https://github.com/bkuberek/codeatc) | Formula | Air traffic control for coding agents: one console for Claude Code and Codex sessions across your machines | `brew install bkuberek/tap/codeatc` |
| [cstudy](https://github.com/bkuberek/coding-study) | Formula | Local, IDE-first practice for coding interviews | `brew install bkuberek/tap/cstudy` |
| [mkcv](https://github.com/bkuberek/mkcv) | Formula | AI-powered CLI that generates ATS-compliant resumes | `brew install bkuberek/tap/mkcv` |
| [ropeshift](https://github.com/bkuberek/ropeshift) | Formula | Self-hosted software factory that runs supervised agent CLIs | `brew install bkuberek/tap/ropeshift` |
| [spmeta](https://github.com/bkuberek/spmeta) | Cask | Now-playing metadata for Spotify | `brew install bkuberek/tap/spmeta` |

A formula installs a tool that Homebrew sets up on your machine (cstudy runs on Homebrew's Python). A cask installs a prebuilt binary (spmeta is a single Go binary per platform).

## Install

Homebrew installs from a third-party tap only after you trust it. Trust this tap once:

```bash
brew trust bkuberek/tap
```

Then install any tool by its full name, as in the table, for example:

```bash
brew install bkuberek/tap/codeatc
```

Homebrew taps this repository on first use.

## Upgrade and remove

```bash
brew update
brew upgrade cstudy        # or: brew upgrade codeatc, brew upgrade spmeta, brew upgrade ropeshift
brew uninstall cstudy      # or: brew uninstall codeatc, brew uninstall spmeta
```

## After installing

- **codeatc** installs `atc-tower` (the console), `atcd` (the machine daemon) and `atc` (the CLI and MCP server). It needs tmux and Claude Code or Codex. Trust the tap first (`brew trust bkuberek/tap`), then install it. Run `atc-tower setup local` to start the console and the daemon as user services, then open the address it prints. See the [README](https://github.com/bkuberek/codeatc#readme) and [codeatc.com](https://codeatc.com).
- **cstudy** needs the language toolchains you practice in (Python via uv, Node.js, Java 21). See the [toolchains guide](https://github.com/bkuberek/coding-study/blob/main/docs/guides/toolchains.md), then run `cstudy init` and `cstudy doctor`.
- **spmeta**: see its [README](https://github.com/bkuberek/spmeta#readme).
- **ropeshift** drives an agent CLI you install and sign in to yourself (Claude Code in this release). Run `ropeshift init`, then see the [onboarding guide](https://github.com/bkuberek/ropeshift/blob/main/docs/onboarding.md). Run the daemon with `brew services start ropeshift` or `ropeshift service install`, not both.

## Issues

Report problems with a tool in that tool's repository.
