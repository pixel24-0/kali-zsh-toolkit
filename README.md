# kali-zsh-toolkit

[![CI](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb950.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Kali%20%2F%20Debian-blue.svg)](#tested-on)
[![Shell](https://img.shields.io/badge/shell-zsh%205.x-red.svg)](#requirements)
[![ShellCheck](https://img.shields.io/badge/lint-shellcheck-2088ff.svg)](#tested-on)

A practical **Zsh configuration suite + shell toolkit for Kali and Debian** — five prompt themes (including the custom **poison-tree**), a modular `zshrc` with three load profiles, seven sysadmin scripts with safe defaults, a one-command installer, and an offline test suite enforced by CI.

```text
┌──(farbod@kali)──[~/projects/kali-lab]─(main ✗)─
└──➜  ./scan.sh -t lab.local
```

<p align="center"><img src="docs/screenshots/poison-tree.png" alt="poison-tree theme" width="720"></p>

## Why this toolkit

Kali ships zsh as the default shell since 2020.4, but most setups are either a huge framework (oh-my-zsh: 200+ plugins you never asked for) or a hand-grown `.zshrc` that nobody dares to touch. This repository takes the middle road: a **small, readable, dependency-free** zsh configuration you can actually audit, plus a set of bash scripts for the boring jobs every Kali/Debian machine needs — update, cleanup, backup, network overview — each with a `--help`, colour output and a dry-run mode where deletion is involved.

Everything is checked on every push by CI (zsh syntax, ShellCheck, functional smoke tests) so a bad commit cannot land quietly.

## Install

```bash
git clone https://github.com/pixel24-0/kali-zsh-toolkit.git
cd kali-zsh-toolkit
./install.sh                       # standard profile + poison-tree theme
exec zsh                           # or: chsh -s "$(command -v zsh)" then re-login
```

That's it. The installer backs up your previous `~/.zshrc` (to `~/.zshrc.bak.<timestamp>`), copies the toolkit to `~/.config/kali-zsh-toolkit/`, writes a thin loader `~/.zshrc`, and symlinks every script into `~/.local/bin`. Personal tweaks belong in `~/.zshrc.local`, which is loaded last and never touched by updates. `./uninstall.sh` reverses everything and restores your backup.

```bash
./install.sh --profile full --theme kali-default   # pick your flavour
./install.sh --dry-run                             # see the plan first
./install.sh --no-symlinks                         # skip the script links
```

**Requirements:** zsh 5.x (`sudo apt install zsh` on Debian/Kali/Ubuntu). No frameworks, no patched fonts, no plugins.

## Profiles — "many versions" by design

The same code base loads three different depths. Set the profile at install time or any time with `export ZSH_PROFILE=...` in `~/.zsh_profile`:

| Profile | What loads | For |
|---|---|---|
| `minimal` | history, navigation, prompt | slow boxes, containers |
| `standard` (default) | + aliases, helper functions, completions | daily driving |
| `full` | + spelling correction, recon/security shortcuts, all colour extras | dedicated Kali lab |

## Five prompt themes

| Theme | Look | Switch with |
|---|---|---|
| **poison-tree** (flagship) | two-line tree prompt, toxic green + poison purple, git status, red failure marker | `set-zsh-theme poison-tree` |
| **kali-default** | faithful replica of the stock Kali prompt | `set-zsh-theme kali-default` |
| **agnoster-lite** | powerline feel without patched fonts | `set-zsh-theme agnoster-lite` |
| **minimal** | one short line | `set-zsh-theme minimal` |
| **dual-info** | calm two-liner with time and path | `set-zsh-theme dual-info` |

`set-zsh-theme <name>` applies instantly and persists the choice in `~/.zsh_theme`; `list-themes` shows what's available; the active theme is marked. Previews of all five live in [`docs/themes.md`](docs/themes.md).

<p align="center">
  <img src="docs/screenshots/kali-default.png" alt="kali-default" width="440">&nbsp;
  <img src="docs/screenshots/dual-info.png" alt="dual-info" width="440">
</p>

## Seven scripts that do real work

| Script | What it does | Safety |
|---|---|---|
| `sysinfo` | colour dashboard: OS, kernel, CPU, memory/disk bars, gateway, LAN IP, top CPU processes | read-only, offline |
| `netinfo` | interfaces, gateway + reachability, DNS, public IP (time-bounded), listening sockets | read-only |
| `update` | apt update → upgradable list → confirm → full-upgrade → autoremove → log | asks before acting, writes `~/.cache/kali-zsh-toolkit/update.log` |
| `cleanup` | apt cache, journal, thumbnails, pip cache — with size estimates | **dry-run by default**, `--apply` to execute |
| `backup` | rotating, timestamped archive of your config + a manifest with the installed-package list | keeps N=5, never touches `~/.ssh` |
| `sec-setup` | installs official Kali **metapackages** by group (`top10`, `recon`, `web`, `wifi`, …) and a ufw/fail2ban hardening checklist | stock distro packages only, confirms first |
| `menu` | plain-text menu over all of the above | runs the same scripts |

Every script answers `--help`, degrades to plain text without a TTY, and keeps destructive actions behind an explicit flag.

## Helper functions in the shell

`mkcd`, `extract` (tar/zip/7z/rar/gz/zst), `up n`, `myip`, `ports`, `serve`, `weather`, `psgrep`, `backup-file`, `colors`, `sysinfo`, `set-zsh-theme`, `list-themes`, `zhelp` — type `zhelp` for the cheat sheet.

<p align="center"><img src="docs/screenshots/sysinfo.png" alt="sysinfo" width="720"></p>

## What's inside

```text
kali-zsh-toolkit/
├── install.sh / uninstall.sh     one-command installer with profiles
├── zsh/
│   ├── zshrc                     profile-aware modular loader
│   ├── config/                   00-paths → 50-completions → 99-prompt
│   └── themes/                   5 prompt themes (.zsh-theme)
├── scripts/                      sysinfo, netinfo, update, cleanup,
│                                 backup, sec-setup, menu
├── tests/run_tests.sh            bash -n + zsh -n + ShellCheck + functional
├── docs/                         themes.md, screenshots/
└── .github/workflows/ci.yml      CI on Ubuntu 22.04 + 24.04
```

## Tested on

* **CI** runs the full suite on Ubuntu 22.04 and 24.04: `bash -n`, `zsh -n` on every config/theme, ShellCheck (`--severity=warning`) on every script, functional tests of the zsh helpers in a sandbox `HOME`, a real `install.sh` run, and smoke tests of `sysinfo`/`cleanup`.
* **Designed for** Kali Linux (rolling), Debian 12/13 and Ubuntu 22.04+; anything with zsh 5.x and coreutils works.

## FAQ

**Does it replace oh-my-zsh?** It replaces the *need* for it. No plugin manager, no 300 ms startup tax, no theme dependencies — and every line is in this repository.

**Will it break my current setup?** The installer never edits existing files: it moves them aside as timestamped backups and `uninstall.sh` restores the newest one.

**Is `sec-setup` shipping hacking tools?** No — it only installs official Kali metapackages from Kali's own repositories and prints a hardening checklist. It ships no tool itself.

**Root?** Nothing needs root to install or run; the two scripts that touch system packages (`update`, `sec-setup`) use `sudo` when available and say so otherwise.

## License

MIT — see [LICENSE](LICENSE). Author: Farbod ([@pixel24-0](https://github.com/pixel24-0)).
