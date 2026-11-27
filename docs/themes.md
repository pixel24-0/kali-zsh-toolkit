# Theme gallery

Every theme ships as a standalone `.zsh-theme` file in [`zsh/themes/`](../zsh/themes/) — no framework required. Switch with:

```zsh
set-zsh-theme <name>     # applies now + persists in ~/.zsh_theme
list-themes              # see what's installed, active one marked
```

---

## poison-tree — the flagship

Two-line tree-shaped prompt. Toxic green identity, poison-purple frame, cyan path, live git segment (`(main ✗)` = dirty work tree), a red `✗ <exit-code>` marker after failed commands, a red `[ROOT]` badge in root sessions, and the clock on the right.

```text
┌──(farbod@kali)──[~/projects/kali-lab]─(main ✗)─
└──➜  ls -la
```

![poison-tree](screenshots/poison-tree.png)

## kali-default — the stock Kali look

A faithful replica of the prompt Kali ships by default, so a fresh toolkit install doesn't feel foreign:

```text
┌──(farbod@kali )─[~/projects/kali-lab]─(main)
└─$
```

![kali-default](screenshots/kali-default.png)

## agnoster-lite — powerline feel, zero font patches

Single line, classic `➜` separators, exit status and time on the right. Renders correctly on every terminal font.

![agnoster-lite](screenshots/agnoster-lite.png)

## minimal — nothing to distract you

One short line for narrow panes and long sessions.

![minimal](screenshots/minimal.png)

## dual-info — calm and informative

Timestamp and path on the first line, a `❯` on the second.

![dual-info](screenshots/dual-info.png)

---

## Real script previews

The scripts also run in colour. `sysinfo` dashboard:

![sysinfo](screenshots/sysinfo.png)

The `menu` launcher:

![menu](screenshots/menu.png)

`cleanup` (dry-run by default):

![cleanup](screenshots/cleanup.png)

`netinfo`:

![netinfo](screenshots/netinfo.png)
