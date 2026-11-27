# kali-zsh-toolkit

[![CI](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb950.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Kali%20%2F%20Debian-blue.svg)](#tested-on)
[![Shell](https://img.shields.io/badge/shell-zsh%205.x-red.svg)](#requirements)
[![ShellCheck](https://img.shields.io/badge/lint-shellcheck-2088ff.svg)](#tested-on)

**The XXXTENTACION zsh toolkit for Kali** — the original personal `~/.zshrc` (the blood-red responsive tree, the themed prompt with the live VPN-aware IP, `S Y S T E M  S T A T U S`, the hack cheat sheet) turned into a modular, tested, CI-checked toolkit with sysadmin scripts and a one-command installer.

> <img src="assets/shir-o-khorshid.svg" width="28" alt="Shir-o-Khorshid" valign="middle"> توضیحات فارسی: [README-fa.md](README-fa.md)

<p align="center"><img src="docs/screenshots/xxx-cmds.png" alt="xxxtentacion theme — tree, tribute and cheat sheet" width="720"></p>

## The flagship theme

`xxxtentacion` is the theme this whole toolkit is built around — imported **verbatim** from the original rc, then wired into the modular loader:

* **Responsive blood-red tree banner** — three sizes picked from your terminal dimensions (`COLUMNS`/`LINES`), gradient 52 → 196, always leaving room below the prompt so it never scrolls away. `Ctrl+L` or `clear` brings it back.
* **Themed prompt** — stock Kali structure (`twoline` / `oneline` / `backtrack`, toggle with `^P`), repainted bold and blood-red (frame 88, user@host 124, path 97, `$` 196).
* **Live IP in the prompt** — default-route interface + address, cached 30 s; hop on a VPN and `tun0` + the new IP appear instantly. `xip` toggles it.
* **`st`** — `S Y S T E M  S T A T U S`: user, OS, kernel, uptime, shell, IP, CPU, memory, disk (+ WAN with `XXX_BANNER_WAN=1`).
* **`xxx`** — the tribute: BAD VIBES FOREVER, R.I.P. Jahseh (1998 — 2018), the hack cheat sheet and a random lyric.
* **Matching syntax highlighting** — commands, strings, paths and errors all take the theme palette; a wrong command shows in blood red, the error code as a red `⨯` on the right.

<p align="center">
  <img src="docs/screenshots/xxxtentacion.png" alt="themed prompt session" width="440">&nbsp;
  <img src="docs/screenshots/xxx-status.png" alt="system status" width="440">
</p>

**Toggles** (in `~/.zshenv` or before the theme block): `XXX_BANNER_OFF=1`, `XXX_BANNER_SIZE=s|m|l`, `XXX_BANNER_QUOTES=0`, `XXX_BANNER_CMDS=0`, `XXX_BANNER_WAN=1`, `XXX_PROMPT_IP=0`.

## Install

```bash
git clone https://github.com/pixel24-0/kali-zsh-toolkit.git
cd kali-zsh-toolkit
./install.sh                       # standard profile + xxxtentacion theme
exec zsh                           # or: chsh -s "$(command -v zsh)" then re-login
```

The installer backs up your previous `~/.zshrc` (`~/.zshrc.bak.<timestamp>`), copies the toolkit to `~/.config/kali-zsh-toolkit/`, writes a thin loader `~/.zshrc`, and symlinks every script into `~/.local/bin`. Personal tweaks go in `~/.zshrc.local`, loaded last and never touched by updates. `./uninstall.sh` reverses everything.

```bash
./install.sh --profile full --theme kali-default   # your flavour
./install.sh --dry-run                             # see the plan first
```

**Requirements:** zsh 5.x (`sudo apt install zsh`). Optional on Kali (auto-detected if present): `zsh-syntax-highlighting`, `zsh-autosuggestions`, `command-not-found`.

## Built for hacking & security

The `full` profile loads `zsh/config/35-pentest.zsh` — documented shortcuts that wrap **stock Kali tools** for the standard recon/assessment workflow on systems you are authorised to test:

| Helper | Wraps |
|---|---|
| `nmapq <host>` / `nmapall <host>` | fast `-sV -sC -T4` scan / full-port fast SYN scan |
| `gobdir <url> [wl]` | gobuster directory search with the right wordlist |
| `enumdns <domain>`, `hdr <url>` | dnsrecon / response-header audit |
| `listening`, `mywan`, `hosts-add` | socket audit, public IP, lab hostname mapping |
| `mon-start` / `mon-stop` | aircrack-ng monitor mode |
| `pentest-help` | the cheat sheet, always one command away |

Nothing here ships a tool or invents an attack — it automates the boring part of the standard workflow and prints exactly what it runs.

## Profiles

| Profile | What loads | For |
|---|---|---|
| `minimal` | history, navigation, prompt | slow boxes, containers |
| `standard` (default) | + aliases, helpers, completions | daily driving |
| `full` | + spelling correction, pentest shortcuts, all colour extras | dedicated Kali lab |

## Five more prompt themes

Besides the flagship: `kali-default` (stock Kali look), `poison-tree`, `agnoster-lite`, `minimal`, `dual-info` — switch with `set-zsh-theme <name>`, list with `list-themes`. Gallery in [`docs/themes.md`](docs/themes.md).

## Seven scripts that do real work

| Script | What it does | Safety |
|---|---|---|
| `sysinfo` | colour dashboard: OS, kernel, CPU, memory/disk bars, gateway, LAN IP, top processes | read-only, offline |
| `netinfo` | interfaces, gateway, DNS, public IP (time-bounded), listening sockets | read-only |
| `update` | apt update → upgradable list → confirm → full-upgrade → autoremove → log | asks before acting |
| `cleanup` | apt cache, journal, thumbnails, pip cache — with size estimates | **dry-run by default**, `--apply` to execute |
| `backup` | rotating config backup + manifest with the installed-package list | keeps N=5, never touches `~/.ssh` |
| `sec-setup` | installs official Kali **metapackages** by group + ufw/fail2ban hardening checklist | stock packages only, confirms first |
| `menu` | plain-text menu over all of the above | runs the same scripts |

Shell helpers: `mkcd`, `extract`, `up n`, `myip`, `ports`, `serve`, `weather`, `psgrep`, `backup-file`, `colors`, `zhelp` — type `zhelp` for the cheat sheet.

## Improvements over the stock Kali rc

The original rc is kept intact where it matters (prompt, theme, keybindings, zstyles). The toolkit adds structure and fixes the weak spots:

* **History 1 000 → 100 000** entries, with the stock `hist_expire_dups_first` / `hist_verify` preserved
* Modular config (`00-paths` → `99-prompt`) instead of one monolithic file, with three load profiles
* A completion cache (rebuilds at most daily) — faster startup than plain `compinit`
* Seven audited sysadmin scripts with dry-run defaults, plus 57 offline tests and CI on Ubuntu 22.04/24.04
* One-command installer with automatic backup and a clean uninstall path

## What's inside

```text
kali-zsh-toolkit/
├── install.sh / uninstall.sh     one-command installer with profiles
├── zsh/
│   ├── zshrc                     profile-aware modular loader
│   ├── highlight-base.zsh        stock Kali syntax-highlight styles
│   ├── config/                   paths, options, aliases, pentest (full),
│   │                             keybindings, completions, plugins, prompt
│   └── themes/                   xxxtentacion (flagship) + 5 alternates
├── scripts/                      sysinfo, netinfo, update, cleanup,
│                                 backup, sec-setup, menu
├── tests/run_tests.sh            bash -n + zsh -n + ShellCheck + functional
└── .github/workflows/ci.yml      CI on Ubuntu 22.04 + 24.04
```

## Tested on

* **CI** runs the full suite on Ubuntu 22.04 and 24.04: `bash -n`, `zsh -n` on every config/theme (including the theme imported from the original rc), ShellCheck on every script, functional tests in a sandbox `HOME`, a real `install.sh` run and smoke tests.
* **Designed for** Kali Linux (rolling), Debian 12/13 and Ubuntu 22.04+.

## FAQ

**Does it replace my current Kali `.zshrc`?** That is exactly what it is for: your rc's theme and behaviour are preserved verbatim as the default theme, and the rest is modularised around it. The installer still backs up your current file.

**Is `sec-setup` shipping hacking tools?** No — it only installs official Kali metapackages from Kali's own repositories and prints a hardening checklist.

**Root?** Nothing needs root to install or run; the two scripts that touch system packages use `sudo` when available and say so otherwise.

## License

MIT — see [LICENSE](LICENSE). Project: **Kali Zsh Toolkit**.
