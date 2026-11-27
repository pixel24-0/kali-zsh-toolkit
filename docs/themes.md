# Theme gallery

Every theme ships as a standalone `.zsh-theme` file in [`zsh/themes/`](../zsh/themes/) — no framework required. Switch with:

```zsh
set-zsh-theme <name>     # applies now + persists in ~/.zsh_theme
list-themes              # see what's installed, active one marked
```

---

## xxxtentacion — the flagship

The account owner's original theme, imported verbatim into the toolkit. Blood-red responsive tree banner (three sizes, picked from the terminal dimensions), the stock-Kali prompt repainted bold and blood-red, a **live VPN-aware IP segment** (`xip` toggles it), `st` for the system status, `xxx` for the tribute + hack cheat sheet + a random lyric, and matching syntax-highlight colours. `Ctrl+L` / `clear` re-renders the tree.

```text
┌──(farbod㉿kali)-[~/projects/kali-lab]─[tun0:10.8.0.2]
└─$ ./scan.sh -t lab.local
```

![xxxtentacion — themed prompt session](screenshots/xxxtentacion.png)

The tribute banner and the cheat sheet (`xxx`):

![xxxtentacion — tree, tribute and cheat sheet](screenshots/xxx-cmds.png)

`S Y S T E M  S T A T U S` (`st`):

![xxxtentacion — system status](screenshots/xxx-status.png)

The tree banner on its own (rendered at startup):

![xxxtentacion — tree banner](screenshots/xxx-banner.png)

**Toggles:** `XXX_BANNER_OFF=1` · `XXX_BANNER_SIZE=s|m|l` · `XXX_BANNER_QUOTES=0` · `XXX_BANNER_CMDS=0` · `XXX_BANNER_WAN=1` · `XXX_PROMPT_IP=0`

## kali-default — the stock Kali look

The plain two-line Kali prompt, untouched: green frame, red username for root, `$` / `#`:

```text
┌──(farbod@kali)-[~/projects/kali-lab]
└─$
```

![kali-default](screenshots/kali-default.png)

## poison-tree — toxic tree

Two-line tree prompt in toxic green + poison purple, git segment, red failure marker, clock on the right.

![poison-tree](screenshots/poison-tree.png)

## agnoster-lite — powerline feel, zero font patches

Single line, classic `➜` separators, exit status and time on the right.

![agnoster-lite](screenshots/agnoster-lite.png)

## minimal — nothing to distract you

One short line for narrow panes and long sessions.

![minimal](screenshots/minimal.png)

## dual-info — calm and informative

Timestamp and path on the first line, a `❯` on the second.

![dual-info](screenshots/dual-info.png)

---

## The scripts also run in colour

`sysinfo` dashboard:

![sysinfo](screenshots/sysinfo.png)

The `menu` launcher:

![menu](screenshots/menu.png)

`cleanup` (dry-run by default):

![cleanup](screenshots/cleanup.png)

`netinfo`:

![netinfo](screenshots/netinfo.png)
