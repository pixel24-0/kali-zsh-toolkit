#!/usr/bin/env bash
# run_tests.sh — offline test suite for kali-zsh-toolkit
# Layers:
#   1. bash -n        every shell script parses
#   2. zsh -n         every zsh file parses
#   3. ShellCheck     every shell script lints (skipped if shellcheck absent)
#   4. functional     zsh functions in a sandbox HOME + script smoke runs
#                     (functional zsh tests need working $( ) command
#                      substitution; they self-skip where it is unavailable)
#   5. install dry-run in a sandbox HOME

set -u
cd "$(dirname "$0")/.."

PASS=0; FAIL=0; SKIP=0
ok()  { PASS=$(( PASS + 1 )); printf '  \033[1;32mPASS\033[0m %s\n' "$1"; }
bad() { FAIL=$(( FAIL + 1 )); printf '  \033[1;31mFAIL\033[0m %s\n' "$1"; }
skip(){ SKIP=$(( SKIP + 1 )); printf '  \033[1;33mSKIP\033[0m %s\n' "$1"; }
section() { printf '\n\033[1;35m== %s ==\033[0m\n' "$1"; }

# ---------------------------------------------------------------- 1. bash -n --
section "bash syntax"
for f in scripts/*.sh install.sh uninstall.sh tests/run_tests.sh; do
  if bash -n "$f" 2>/tmp/zk_basherr; then ok "bash -n $f"
  else bad "bash -n $f — $(head -1 /tmp/zk_basherr)"; fi
done

# ---------------------------------------------------------------- 2. zsh -n ---
section "zsh syntax"
if command -v zsh > /dev/null 2>&1; then
  ZSH_BIN="$(command -v zsh)"
  for f in zsh/zshrc zsh/config/*.zsh zsh/themes/*.zsh-theme; do
    if timeout 10 "$ZSH_BIN" -n "$f" < /dev/null > /dev/null 2>/tmp/zk_zsherr; then ok "zsh -n $(basename "$f")"
    else bad "zsh -n $f — $(head -1 /tmp/zk_zsherr)"; fi
  done
else
  skip "zsh not installed — install zsh for full coverage"
  ZSH_BIN=""
fi

# ------------------------------------------------------------ 3. ShellCheck ---
section "shellcheck"
SC_BIN=""
if command -v shellcheck > /dev/null 2>&1; then SC_BIN="shellcheck"
elif [[ -x /tmp/tools/shellcheck-v0.10.0/shellcheck ]]; then SC_BIN="/tmp/tools/shellcheck-v0.10.0/shellcheck"
fi
if [[ -n "$SC_BIN" ]]; then
  for f in scripts/*.sh install.sh uninstall.sh; do
    if "$SC_BIN" --severity=warning "$f" > /tmp/zk_scerr 2>&1; then ok "shellcheck $f"
    else bad "shellcheck $f — $(head -2 /tmp/zk_scerr | tr '\n' ' ')"; fi
  done
else
  skip "shellcheck not available"
fi

# ------------------------------------------------------- 4. functional: zsh ---
section "functional: zsh helpers"
if [[ -n "$ZSH_BIN" ]]; then
  # command-substitution probe: some hardened/sandboxed zsh builds cannot
  # run $( ) at all — in that case only the render-independent checks run.
  if timeout 5 "$ZSH_BIN" -f -c 'x=$(echo probe)' < /dev/null > /dev/null 2>&1; then
    CMD_SUB_OK=1
  else
    CMD_SUB_OK=0
    skip "zsh command substitution unavailable in this environment"
  fi

  SANDBOX="$(mktemp -d)"
  mkdir -p "$SANDBOX/home/.config"
  cat > "$SANDBOX/home/.zshrc" <<EOF
ZSH_TOOLKIT_HOME=$PWD
source $PWD/zsh/zshrc
EOF

  if (( CMD_SUB_OK )); then
    out="$(HOME="$SANDBOX/home" TERM=xterm timeout 20 "$ZSH_BIN" -f -c '
      source ~/.zshrc
      mkcd "$HOME/a/b/c" && [[ $PWD == "$HOME/a/b/c" ]] && echo mkcd_ok
      up 2 && [[ $PWD == "$HOME/a" ]] && echo up_ok
      echo t > "$HOME/f.txt"; backup-file "$HOME/f.txt" > /dev/null
      [[ -f "$HOME/f.txt.bak" ]] && echo bak_ok
      mkdir -p "$HOME/d"; tar -C "$HOME/d" -czf "$HOME/a.tgz" .
      extract "$HOME/a.tgz" > /dev/null; [[ -d "$HOME/a" ]] && echo extract_ok
      set-zsh-theme kali-default > /dev/null
      [[ "$(cat "$HOME/.zsh_theme")" == "kali-default" ]] && echo theme_ok
      print -rP -- "$PROMPT" > /dev/null && echo prompt_ok
    ' < /dev/null 2>/dev/null)"
    for t in mkcd up bak extract theme prompt; do
      case "$out" in *"${t}_ok"*) ok "zsh $t" ;; *) bad "zsh $t" ;; esac
    done

    # git segment inside a real repository (identity: runners have none)
    out="$(HOME="$SANDBOX/home" TERM=xterm timeout 20 "$ZSH_BIN" -f -c '
      source ~/.zshrc
      mkdir -p "$HOME/repo" && cd "$HOME/repo"
      git -c user.name=t -c user.email=t@t init -q .
      git -c user.name=t -c user.email=t@t commit -q --allow-empty -m init
      seg="$(zk_git_info)"
      [[ "$seg" == *main* || "$seg" == *master* ]] && echo gitinfo_ok
      # the segment ignores untracked files by design — stage one instead
      touch dirty.txt
      git add dirty.txt
      seg2="$(zk_git_info)"
      [[ "$seg2" == *"✗"* ]] && echo gitdirty_ok
    ' < /dev/null 2>/dev/null)"
    for t in gitinfo gitdirty; do
      case "$out" in *"${t}_ok"*) ok "zsh $t" ;; *) bad "zsh $t" ;; esac
    done
  fi

  # render-independent: themes source cleanly and define PROMPT
  for t in "$PWD"/zsh/themes/*.zsh-theme; do
    name="$(basename "$t" .zsh-theme)"
    if timeout 10 "$ZSH_BIN" -f -c "
      typeset -g ZK_PROMPT_GIT=''; typeset -g ZK_PT_ROOT=''
      source '$t'; print -rP -- \"\${PROMPT}\" > /dev/null
    " < /dev/null > /dev/null 2>&1; then ok "theme renders: $name"
    else bad "theme renders: $name"; fi
  done
  rm -rf "$SANDBOX"
else
  skip "functional zsh tests need zsh"
fi

# --------------------------------------------------- 5. functional: scripts ---
section "functional: scripts"
for f in scripts/*.sh; do
  if timeout 10 bash "$f" --help > /dev/null 2>&1; then ok "--help $(basename "$f")"
  else bad "--help $(basename "$f")"; fi
done
if timeout 20 bash scripts/sysinfo.sh --no-color > /tmp/zk_sysout 2>&1 && grep -q "Kernel" /tmp/zk_sysout; then
  ok "sysinfo output"
else bad "sysinfo output"; fi
if timeout 20 bash scripts/netinfo.sh --fast --no-color > /dev/null 2>&1; then ok "netinfo --fast"
else bad "netinfo --fast"; fi
if timeout 20 bash scripts/cleanup.sh --no-color > /dev/null 2>&1; then ok "cleanup dry-run"
else bad "cleanup dry-run"; fi
if timeout 20 bash scripts/backup.sh /tmp/zk_bak_$$ --dry-run --name test > /dev/null 2>&1; then
  ok "backup dry-run"
else bad "backup dry-run"; fi
if timeout 10 bash scripts/sec-setup.sh --no-color > /dev/null 2>&1; then ok "sec-setup list"
else bad "sec-setup list"; fi
if timeout 10 bash scripts/sec-setup.sh --install nope-group --dry-run > /dev/null 2>&1; then :; fi  # bad group exits non-zero, expected
if ! timeout 10 bash scripts/sec-setup.sh --install nope-group --dry-run > /dev/null 2>&1; then ok "sec-setup rejects unknown group"
else bad "sec-setup rejects unknown group"; fi

# ------------------------------------------------- 6. installer dry-run -------
section "installer"
SANDBOX2="$(mktemp -d)"
if timeout 20 env HOME="$SANDBOX2" bash install.sh --dry-run --profile full --theme dual-info > /tmp/zk_instout 2>&1 \
   && grep -q "DRY RUN" /tmp/zk_instout; then
  ok "install.sh --dry-run"
else bad "install.sh --dry-run"; fi
if timeout 30 env HOME="$SANDBOX2" bash install.sh --profile full --theme dual-info > /tmp/zk_instout2 2>&1 \
   && [[ -x "$SANDBOX2/.config/kali-zsh-toolkit/scripts/sysinfo.sh" ]] \
   && grep -q "ZSH_TOOLKIT_HOME" "$SANDBOX2/.zshrc"; then
  ok "install.sh real run in sandbox HOME"
else bad "install.sh real run in sandbox HOME"; fi
if timeout 20 env HOME="$SANDBOX2" bash uninstall.sh --yes > /dev/null 2>&1 \
   && [[ ! -d "$SANDBOX2/.config/kali-zsh-toolkit" ]]; then
  ok "uninstall.sh removes toolkit"
else bad "uninstall.sh removes toolkit"; fi
rm -rf "$SANDBOX2"

# ------------------------------------------------------------------ summary ---
section "summary"
printf '  pass: %s   fail: %s   skip: %s\n' "$PASS" "$FAIL" "$SKIP"
if (( FAIL > 0 )); then exit 1; fi
printf '  \033[1;32mall tests passed\033[0m\n'
