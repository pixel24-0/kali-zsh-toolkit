# xxxtentacion — the XXXTENTACION theme for kali-zsh-toolkit
# Blood-red responsive tree banner, themed prompt with live local IP (VPN-aware),
# S Y S T E M  S T A T U S, hack cheat sheet and tribute commands.
#
# Imported verbatim from the original ~/.zshrc written by the account owner — only the
# surrounding rc plumbing moved into zsh/config/*.zsh modules.
#
# Toggles (before this block or in ~/.zshenv):
#     XXX_BANNER_OFF=1       # whole theme off (falls back to stock Kali prompt)
#     XXX_BANNER_SIZE=s|m|l  # force tree size
#     XXX_BANNER_QUOTES=0    # no random lyric (inside xxx)
#     XXX_BANNER_CMDS=0      # no cheat sheet (inside xxx)
#     XXX_BANNER_WAN=1       # external IP in st (curl, 2s)
#     XXX_PROMPT_IP=0        # no local IP in prompt (toggle with xip)
# ------------------------------------------------------------------

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        # We have color support; assume it's compliant with Ecma-48
        # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
        # a case would tend to support setf rather than setaf.)
        color_prompt=yes
    else
        color_prompt=
    fi
fi

configure_prompt() {
    prompt_symbol=㉿
    # Skull emoji for root terminal
    #[ "$EUID" -eq 0 ] && prompt_symbol=💀
    case "$PROMPT_ALTERNATIVE" in
        twoline)
            PROMPT=$'%F{%(#.blue.green)}┌──${debian_chroot:+($debian_chroot)─}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))─}(%B%F{%(#.red.blue)}%n'$prompt_symbol$'%m%b%F{%(#.blue.green)})-[%B%F{reset}%(6~.%-1~/…/%4~.%5~)%b%F{%(#.blue.green)}]\n└─%B%(#.%F{red}#.%F{blue}$)%b%F{reset} '
            # Right-side prompt with exit codes and background processes
            #RPROMPT=$'%(?.. %? %F{red}%B⨯%b%F{reset})%(1j. %j %F{yellow}%B⚙%b%F{reset}.)'
            ;;
        oneline)
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{%(#.red.blue)}%n@%m%b%F{reset}:%B%F{%(#.blue.green)}%~%b%F{reset}%(#.#.$) '
            RPROMPT=
            ;;
        backtrack)
            PROMPT=$'${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%B%F{red}%n@%m%b%F{reset}:%B%F{blue}%~%b%F{reset}%(#.#.$) '
            RPROMPT=
            ;;
    esac
    unset prompt_symbol
}

# The following block is surrounded by two delimiters.
# These delimiters must not be modified. Thanks.
# START KALI CONFIG VARIABLES
PROMPT_ALTERNATIVE=twoline
NEWLINE_BEFORE_PROMPT=yes
# STOP KALI CONFIG VARIABLES

if [ "$color_prompt" = yes ]; then
    # override default virtualenv indicator in prompt
    VIRTUAL_ENV_DISABLE_PROMPT=1

    configure_prompt

    # enable syntax-highlighting
    if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
        . /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
        ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)
        ZSH_HIGHLIGHT_STYLES[default]=none
        ZSH_HIGHLIGHT_STYLES[unknown-token]=underline
        ZSH_HIGHLIGHT_STYLES[reserved-word]=fg=cyan,bold
        ZSH_HIGHLIGHT_STYLES[suffix-alias]=fg=green,underline
        ZSH_HIGHLIGHT_STYLES[global-alias]=fg=green,bold
        ZSH_HIGHLIGHT_STYLES[precommand]=fg=green,underline
        ZSH_HIGHLIGHT_STYLES[commandseparator]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[autodirectory]=fg=green,underline
        ZSH_HIGHLIGHT_STYLES[path]=bold
        ZSH_HIGHLIGHT_STYLES[path_pathseparator]=
        ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]=
        ZSH_HIGHLIGHT_STYLES[globbing]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[history-expansion]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[command-substitution]=none
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[process-substitution]=none
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[single-hyphen-option]=fg=green
        ZSH_HIGHLIGHT_STYLES[double-hyphen-option]=fg=green
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument]=none
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]=fg=yellow
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]=fg=yellow
        ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]=fg=yellow
        ZSH_HIGHLIGHT_STYLES[rc-quote]=fg=magenta
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[assign]=none
        ZSH_HIGHLIGHT_STYLES[redirection]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[comment]=fg=black,bold
        ZSH_HIGHLIGHT_STYLES[named-fd]=none
        ZSH_HIGHLIGHT_STYLES[numeric-fd]=none
        ZSH_HIGHLIGHT_STYLES[arg0]=fg=cyan
        ZSH_HIGHLIGHT_STYLES[bracket-error]=fg=red,bold
        ZSH_HIGHLIGHT_STYLES[bracket-level-1]=fg=blue,bold
        ZSH_HIGHLIGHT_STYLES[bracket-level-2]=fg=green,bold
        ZSH_HIGHLIGHT_STYLES[bracket-level-3]=fg=magenta,bold
        ZSH_HIGHLIGHT_STYLES[bracket-level-4]=fg=yellow,bold
        ZSH_HIGHLIGHT_STYLES[bracket-level-5]=fg=cyan,bold
        ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]=standout
    fi
else
    PROMPT='${debian_chroot:+($debian_chroot)}%n@%m:%~%(#.#.$) '
fi
unset color_prompt force_color_prompt

toggle_oneline_prompt(){
    if [ "$PROMPT_ALTERNATIVE" = oneline ]; then
        PROMPT_ALTERNATIVE=twoline
    else
        PROMPT_ALTERNATIVE=oneline
    fi
    configure_prompt
    zle reset-prompt
}
zle -N toggle_oneline_prompt
bindkey ^P toggle_oneline_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*|Eterm|aterm|kterm|gnome*|alacritty)
    TERM_TITLE=$'\e]0;${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%n@%m: %~\a'
    ;;
*)
    ;;
esac

precmd() {
    # Print the previously configured title
    print -Pnr -- "$TERM_TITLE"

    # Print a new line before the prompt, but only if it is not the first line
    if [ "$NEWLINE_BEFORE_PROMPT" = yes ]; then
        if [ -z "$_NEW_LINE_BEFORE_PROMPT" ]; then
            _NEW_LINE_BEFORE_PROMPT=1
        else
            print ""
        fi
    fi
}

# ====================================================================
#  XXXTENTACION THEME — RESPONSIVE TREE (neofetch style)
#  Dar shoroo: faghat derakht-e tatoo (gradian-e ghermez) + quote.
#  RESPONSIVE: 3 size-e derakht; size bar asas-e terminal:
#      COLUMNS < 76                     -> S (26 sotoon)
#      COLUMNS >= 76 (Kali 80x24)       -> M (40x18)
#      COLUMNS >= 96 va LINES >= 31     -> L (52 sotoon)
#  Ghanoon: derakht + 1 khat-e khali + 2 khat-e prompt = hadeaksar
#  LINES-5  ->  paiin-e prompt hamesha 2-3 khat FAZA-e khali mimune,
#  pas vaghti minevisi, derakht foran nemire bala (scroll nakone).
#  size-e dasti: XXX_BANNER_SIZE=s|m|l
#
#  Derakht raft bala? bargardoonesh:
#      Ctrl+L  ya  clear   ->  safhe pak mishe + derakht dobare bala miad
#
#  Farman-ha (faghat vaghti khodet bezani):
#      st   -> S Y S T E M   S T A T U S (user/os/kernel/uptime/shell/
#              ip/cpu/mem/disk + ba XXX_BANNER_WAN=1 -> wan)
#      xxx  -> BAD VIBES FOREVER + R.I.P. + cheat sheet + lyric-e random
#  Prompt-e terminal ham theme shod: BOLD + siah-tar (frame=88, user@host=124,
#  path/IP=safid, $=196; root: hame safid) + IP-e local ba dev dar prompt:
#      xip   -> IP roshan/khamosh dar prompt (cache 30s; VPN -> foran tun0)
#  Command ha ham rang-e theme migiran (syntax-highlight: command-e eshtebah
#  = ghermez-e khun). code-e khata: ⨯ ghermez dar samt-e rast. ^P = one/twoline.
#  Title-e terminal dast nakhorde (az config-e khode Kali miad).
# ------------------------------------------------------------------
#  Toggles (mitooni ghabl az in block ya dar ~/.zshenv bezari):
#      XXX_BANNER_OFF=1       # hame-ye theme khamush
#      XXX_BANNER_SIZE=s|m|l  # size-e derakht ro majboori kon
#      XXX_BANNER_QUOTES=0    # lyric-e random khamush (dakhele xxx)
#      XXX_BANNER_CMDS=0      # cheat sheet khamush (dakhele xxx)
#      XXX_BANNER_WAN=1       # IP-e khareji (curl, 2s) — dakhele st
#      XXX_PROMPT_IP=0        # IP-e local dar prompt khamush (ya ba xip)
# ====================================================================

[[ -o interactive && -t 1 || ${XXX_BANNER_FORCE:-0} == 1 ]] || return 0
[[ ${XXX_BANNER_OFF:-0} == 1 ]] || {

typeset -g XXX_BANNER_QUOTES=${XXX_BANNER_QUOTES:-1}
typeset -g XXX_BANNER_CMDS=${XXX_BANNER_CMDS:-1}
typeset -g XXX_BANNER_WAN=${XXX_BANNER_WAN:-0}

# ---------- IP dar prompt (ba xip roshan/khamosh mishe) ----------
# IP-e LOCAL-e masir-e default + name-e interface (wlan0/eth0/tun0/...).
# Baraye hack karbordiye: beri tu VPN -> foran tun0 + IP-e jadid miyofte.
# Cache: har 30 sanie yek bar check, ke har prompt kut nashe.
# xip    -> IP ON/OFF dar prompt  |  XXX_PROMPT_IP=0 -> az aval khamush
typeset -g XXX_PROMPT_IP=${XXX_PROMPT_IP:-1}
typeset -g xxx_ip_seg='' xxx_ip_cache='' xxx_ip_dev='' xxx_ip_ts=-999
_xxx_ip_refresh() {
  (( $+commands[ip] )) || return 0
  (( SECONDS - xxx_ip_ts < 30 )) && return 0
  xxx_ip_ts=$SECONDS
  local pair
  pair=$(command ip -4 route get 1.1.1.1 2>/dev/null | awk '{d="";s="";for(i=1;i<NF;i++){if($i=="dev")d=$(i+1);if($i=="src")s=$(i+1)};print d":"s;exit}')
  [[ -n $pair ]] || return 0
  xxx_ip_dev=${pair%%:*}
  xxx_ip_cache=${pair#*:}
}
_xxx_ip_precmd() {
  if [[ $XXX_PROMPT_IP == 1 ]]; then
    _xxx_ip_refresh
    if [[ -n $xxx_ip_cache ]]; then
      xxx_ip_seg=" %F{88}─[%F{124}${xxx_ip_dev}%F{88}:%F{97}${xxx_ip_cache}]"
    else
      xxx_ip_seg=''
    fi
  else
    xxx_ip_seg=''
  fi
}
[[ -o interactive ]] && precmd_functions+=( _xxx_ip_precmd )

xip() {
  if [[ $XXX_PROMPT_IP == 1 ]]; then
    XXX_PROMPT_IP=0
    xxx_ip_seg=''
    print -P '  %F{196}xip%f %F{97}IP OFF%f  %F{240}(az prompt hazf shod — dobare: xip)%f'
  else
    XXX_PROMPT_IP=1
    xxx_ip_ts=-999
    _xxx_ip_precmd
    print -P "  %F{196}xip%f %F{97}IP ON%f  %F{240}${xxx_ip_dev:-?}:${xxx_ip_cache:-no-ip}%f"
  fi
  return 0
}

# ---------- prompt-e terminal: shekl-e Kali, BOLD + siah-tar ----------
# Hamin configure_prompt dobare tarif mishe (tarif-e akhar barandast) va
# ejra mishe -> PROMPT-e theme. Strukture Kali sakt: twoline/oneline/
# backtrack, ^P (toggle_oneline_prompt), chroot/virtualenv, path-e kutah.
# Hame-ye khat BOLD. Palette-e siah-tar: 88 ghermez-e khun-e tir (frame),
# 124 ghermez-e tirik (user@host + dev), 97 safid (path + IP), 196 ($ + ⨯).
# Root: hame safid-e 97 (signal-e bolande root). ${xxx_ip_seg} = IP-e xip.
# XXX_BANNER_OFF=1 -> in block ba hamum prompt-e Kali bar migarde.
configure_prompt() {
  prompt_symbol=㉿
  # Skull emoji for root terminal
  #[ "$EUID" -eq 0 ] && prompt_symbol=💀
  case "$PROMPT_ALTERNATIVE" in
    twoline)
      PROMPT=$'%B%F{%(#.97.88)}┌──${debian_chroot:+($debian_chroot)─}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))─}%F{%(#.97.124)}%n'$prompt_symbol$'%m%F{%(#.97.88)})-[%F{%(#.97.97)}%(6~.%-1~/…/%4~.%5~)%F{%(#.97.88)}]${xxx_ip_seg}%f\n%F{%(#.97.88)}└─%(#.%F{97}#.%F{196}$)%b%F{reset} '
      # RPROMPT: code-e khata (⨯ ghermez) + kar-haye background (⚙) —
      # faghat vaghti khata bashe / job bashe neshoon miad. Nikhasti? comment kon.
      RPROMPT=$'%(?.. %F{196}%B%? ⨯%b%F{reset})%(1j. %j %F{240}%B⚙%b%F{reset}.)'
      ;;
    oneline)
      PROMPT=$'%B${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%F{%(#.97.124)}%n@%m%F{reset}:%F{%(#.97.97)}%~%F{%(#.97.88)}${xxx_ip_seg}%(#.%F{97}#.%F{196}$)%b%F{reset} '
      RPROMPT=
      ;;
    backtrack)
      PROMPT=$'%B${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename $VIRTUAL_ENV))}%F{%(#.97.196)}%n@%m%F{reset}:%F{%(#.97.124)}%~%F{%(#.97.88)}${xxx_ip_seg}%(#.%F{97}#.%F{196}$)%b%F{reset} '
      RPROMPT=
      ;;
  esac
  unset prompt_symbol
}
configure_prompt

# ---------- command ha ham theme shodan (effect ro command ha) ----------
# age zsh-syntax-highlighting nasb bashe (tu config-e Kali hast), style-ha
# be palette-e XXX miman: command-e eshtebah = ghermez-e khun-e 196 bold,
# option/string-ha = ghermez-e tir (124/160), path = safid-e bold, separator
# va redirection = 88. Hame ba prompt va banner yek family mishan.
[[ -n $ZSH_HIGHLIGHT_VERSION ]] && {
  ZSH_HIGHLIGHT_STYLES[default]='none'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=196,bold'
  ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=88,bold'
  ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=124,underline'
  ZSH_HIGHLIGHT_STYLES[global-alias]='fg=124,bold'
  ZSH_HIGHLIGHT_STYLES[precommand]='fg=124,bold'
  ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=88,bold'
  ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=124,underline'
  ZSH_HIGHLIGHT_STYLES[path]='bold'
  ZSH_HIGHLIGHT_STYLES[globbing]='fg=124,bold'
  ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=196,bold'
  ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]='fg=240'
  ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]='fg=240'
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=160'
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=160'
  ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=88,bold'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=124'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=124'
  ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=124'
  ZSH_HIGHLIGHT_STYLES[rc-quote]='fg=160'
  ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=160,bold'
  ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=160,bold'
  ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=160,bold'
  ZSH_HIGHLIGHT_STYLES[redirection]='fg=88,bold'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=240'
  ZSH_HIGHLIGHT_STYLES[arg0]='fg=97,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-error]='fg=196,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-1]='fg=88,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-2]='fg=124,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-3]='fg=160,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-4]='fg=97,bold'
  ZSH_HIGHLIGHT_STYLES[bracket-level-5]='fg=250,bold'
  ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]='standout'
}
# pishnahad-e tarikhche (autosuggestion) ham siah-tar beshe
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=88'

# ---------- derakht (chap, responsive) + quote (rast) ----------
_xxx_banner() {
  local -a shades=(52 88 124 160 196)   # gradian: ghermez-e tir -> ghermez-e khuni
  local -a tree_s=(
    '       .         ::..:.'
    '    ..  #  # .: ##+:'
    '      ::#:.#:#.@++:..:'
    '   .  .#.+@.#+@++.++:.:.'
    ' . .:++.+..##@..++:..   .'
    ' .+:.:@+ ::+@@#: +...:+#:.'
    '       +#@  @#.:#:::'
    '         .++@+.'
    '           :@:'
    '           +@'
    '           :@'
    '           #@:'
    '          .:++'
  )
  local -a tree_m=(
    '                          .-=   :=-'
    '           =#-   =:  -:  +@*+#*=:'
    '      -==-::=@  .@= -% .*@*-:--.'
    '         .--+@= =##=@=.@%-+*+-  :=.'
    '    :    -#+ :%*@.+@.-@@@%+ :*#=:  :'
    '    :*- :. *%  :#%:%@@*...-%@#=+=+=.'
    ' --.  :**##.=++-.#@%@* -*#=.        -+:.'
    '  =#%===+@@= .-:+%@@@+@#: -#:-  ::=%+:::'
    '          -%+.@:  -@@=. :**=-=*+-::-=:.'
    '          -=%%@#: #@#+*=+=--:'
    '               :+*@@=.'
    '                 .@@*'
    '                 .@+'
    '                 -@#'
    '                 :@#'
    '                 :@@.'
    '                -@@@%'
    '                -..=*='
  )
  local -a tree_l=(
    '                                    ::     .-:'
    '              :=.                -%%+::-+**=.'
    '               =%+    +#   :%.  :@@*#@@*:'
    '       .+*=:.   +@:   %%  .%#  :%@%+-:...'
    '          .-=+*#@@=   %%. #@- #@@- :=+*=.'
    '            -=  :%%.=#=@@%%= *@@++%%=. ..-*#-'
    '     .      -#%- .%%#@:.%@. *@@@@%+. -#%+-.   .'
    '     -#=      #@+  :#@* -@%%@%-:-  -%@*----+**='
    '      .+*-.*+. *@.   -@%:%@@#.  :+#@#*+===-.      .'
    ' :=-.   .+%#*@: =##+: =@%@@@: =#@*-            =#=.'
    '  .-*%*=---#@@#   .-*%@@@@@=:%@#.  +- :      =%*.'
    '  :===::::-=*@@= .#-  :+@@@%@*:  -%%=-:.-*#*#%%***=:'
    '             .+@*.#*    *@@+   :*%=:=+*#=:    ..'
    '             --+@@@@:  :@@#-=+*##*+*+-'
    '             ..::--*%%=%@@@*+-'
    '                     :=@@@-'
    '                       %@@%.'
    '                       #@%-'
    '                      .@@+'
    '                      :@@%'
    '                      .@@@'
    '                       %@%'
    '                      .@@@.'
    '                      #@@@#.'
    '                    :##+%@@*'
    '                        .:-+.'
  )

  # size-e responsive: bar asas-e andazeye terminal (ya dasti ba XXX_BANNER_SIZE)
  # -5 = 2 khat-e prompt + 1 khat-e khali + 2 khat baraye TYPING (fazaye nafas)
  local -a tree
  local tw size=m
  (( ${COLUMNS:-80} < 76 )) && size=s
  if (( ${COLUMNS:-80} >= 96 && ${LINES:-24} - 5 >= ${#tree_l} )); then
    size=l
  elif (( ${LINES:-24} - 5 < ${#tree_m} )); then
    size=s
  fi
  case ${XXX_BANNER_SIZE:-} in
    s|m|l) size=$XXX_BANNER_SIZE ;;
  esac
  case $size in
    s) tree=("$tree_s[@]"); tw=26 ;;
    l) tree=("$tree_l[@]"); tw=52 ;;
    *) tree=("$tree_m[@]"); tw=40 ;;
  esac

  # format-ha ba pahna-ye size-e entekhabi (responsive padding)
  local f_row f_txt
  f_row="\e[38;5;%sm%-${tw}s\e[0m"
  f_txt="\e[38;5;%sm%-${tw}s\e[0m  \e[2;3;38;5;244m%s\e[0m"

  # sotun-e rast: faghat quote (etelaat -> farman-e st)
  local -a rtxt rcol
  rtxt=() rcol=()
  rcol+=(''); rtxt+=('')
  rcol+=('2;3;38;5;244'); rtxt+=('"Leafless tree — without restraint')
  rcol+=('2;3;38;5;244'); rtxt+=('and no burden in attachment."')
  rcol+=('2;3;38;5;244'); rtxt+=('— XXXTentacion, on his tree tattoo')

  # MOHEM: had-e halghe = bozorgtarin-e (tool-e derakht, tool-e rast)
  # vagarna derakht be andazeye sotun-e rast boride mishe (bug-e nesf)!
  local n=${#rtxt} i ti c trow rci rtx lbl val
  (( ${#tree} > n )) && n=${#tree}
  for (( i = 1; i <= n; i++ )); do
    ti=$i; (( ti > ${#tree} )) && ti=${#tree}
    trow=${tree[$i]:-}
    c=${shades[$(( (ti - 1) * 4 / (${#tree} - 1) + 1 ))]}
    rci=${rcol[$i]:-}
    rtx=${rtxt[$i]:-}
    case $rci in
      '') printf "$f_row\n" "$c" "$trow" ;;
      *)  printf "$f_txt\n" "$c" "$trow" "$rtx" ;;
    esac
  done
  print
}

# ---------- Ctrl+L / clear: derakht bargarde bala ----------
# Terminal output-e sabet nadare; vaghti minevisi va scroll mishe, derakht
# bala mire. Ba in do ta har vaghti khasti dobare "biare bala":
_xxx_clear_widget() {
  printf '\e[H\e[2J'
  _xxx_banner
  zle reset-prompt
}
command -v zle >/dev/null 2>&1 && {
  zle -N _xxx_clear_widget
  bindkey '^L' _xxx_clear_widget
}
clear() {
  command clear
  [[ -t 1 ]] && _xxx_banner
  return 0
}

# ---------- farman-e st: S Y S T E M   S T A T U S ----------
_xxx_row() {
  printf '\e[38;5;52m│\e[0m  \e[38;5;240m%-8s\e[0m\e[97m%s\e[0m\n' "$1" "$2"
}
_xxx_status() {
  local os kernel up shell_v ip cpu cores mem disk wan
  os=$(grep -m1 PRETTY_NAME /etc/os-release 2>/dev/null | cut -d'"' -f2)
  kernel=$(uname -r)
  up=$(uptime -p 2>/dev/null | sed 's/^up //')
  shell_v=$(zsh --version 2>/dev/null); shell_v=${shell_v%% \(*}
  ip=$(hostname -I 2>/dev/null | awk '{print $1}')
  cpu=$(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | sed 's/^ *//')
  [[ -n $cpu ]] || cpu=$(uname -m)
  cores=$(nproc 2>/dev/null)
  case $cores in
    ''|*[!0-9]*) cores='' ;;
    *) cores="  x$cores" ;;
  esac
  cpu="${cpu:0:40}$cores"
  mem=$(free -h 2>/dev/null | awk '/^Mem:/ {print $3" / "$2}')
  disk=$(df -h / 2>/dev/null | awk 'NR==2 {print $3" / "$2}')
  [[ -n $os      ]] || os='-'
  [[ -n $up      ]] || up='-'
  [[ -n $shell_v ]] || shell_v='-'
  [[ -n $ip      ]] || ip='offline'
  [[ -n $mem     ]] || mem='-'
  [[ -n $disk    ]] || disk='-'
  print
  printf '\e[1;38;5;196m┌──\e[0m\e[38;5;240m S Y S T E M   S T A T U S \e[0m\n'
  _xxx_row 'user'   "${USER}@${HOST:-$(hostname)}"
  _xxx_row 'os'     "${os:0:45}"
  _xxx_row 'kernel' "${kernel:0:45}"
  _xxx_row 'uptime' "${up:0:30}"
  _xxx_row 'shell'  "$shell_v"
  _xxx_row 'ip'     "${ip:0:45}"
  _xxx_row 'cpu'    "$cpu"
  _xxx_row 'mem'    "$mem"
  _xxx_row 'disk'   "$disk"
  if [[ $XXX_BANNER_WAN == 1 ]]; then
    wan=$(curl -s --max-time 2 ifconfig.me 2>/dev/null)
    [[ -n $wan ]] && _xxx_row 'wan' "${wan:0:40}"
  fi
  printf '\e[1;38;5;196m└──\e[0m\n'
}
st() {
  print
  _xxx_status
  print
}

# ---------- cheat sheet-e hack (dakhele xxx) ----------
_xxx_cmd() {
  printf '\e[38;5;52m│\e[0m \e[38;5;240m%-7s\e[0m \e[97m%-37s\e[0m \e[38;5;244m%s\e[0m\n' "$1" "$2" "$3"
}
_xxx_cmds() {
  print
  printf '\e[1;38;5;196m┌──\e[0m\e[38;5;240m H A C K   C H E A T   S H E E T\e[0m\n'
  _xxx_cmd 'recon'   'nmap -sV -sC -T4 <ip>'                'scan services + versions'
  _xxx_cmd 'recon'   'sudo nmap -p- --min-rate 5000 <ip>'   'all ports, fast SYN scan'
  _xxx_cmd 'recon'   'dnsrecon -d <domain>'                 'DNS enumeration'
  _xxx_cmd 'web'     'gobuster dir -u <url> -w <wordlist>'  'find hidden directories'
  _xxx_cmd 'web'     'nikto -h <url>'                       'web server vuln scan'
  _xxx_cmd 'web'     'sqlmap -u "<url>" --batch'            'auto SQL injection'
  _xxx_cmd 'exploit' 'searchsploit <service>'               'find public exploits'
  _xxx_cmd 'exploit' 'msfconsole -q'                        'metasploit console'
  _xxx_cmd 'crack'   'hydra -l admin -P rockyou.txt ssh://<ip>' 'SSH brute force'
  _xxx_cmd 'crack'   'john hash.txt --wordlist=rockyou.txt' 'offline hash cracking'
  _xxx_cmd 'crack'   'hashcat -m 0 hash.txt rockyou.txt'    'GPU hash cracking'
  _xxx_cmd 'wifi'    'sudo airmon-ng start wlan0'           'enable monitor mode'
  _xxx_cmd 'wifi'    'sudo airodump-ng wlan0mon'            'capture WPA handshakes'
  _xxx_cmd 'sniff'   'sudo tcpdump -i eth0 -w out.pcap'     'sniff traffic to file'
  _xxx_cmd 'post'    'ss -tulnp'                            'listening sockets'
  _xxx_cmd 'post'    'sudo ./linpeas.sh'                    'linux privesc enum'
  _xxx_cmd 'theme'   'xip'                                  'IP on/off dar prompt'
  printf '\e[1;38;5;196m└──\e[0m\n'
}

# ---------- farman-e xxx: tribute + cheat sheet + lyric (khoshgel) ----------
xxx() {
  print
  printf '\e[1;38;5;196m%s\e[0m\n' '╔══════════════════════════════════════════════╗'
  printf '\e[1;38;5;196m║\e[0m\e[1;97m%s\e[0m\e[1;38;5;196m║\e[0m\n' '      B A D   V I B E S   F O R E V E R       '
  printf '\e[1;38;5;196m%s\e[0m\n' '╚══════════════════════════════════════════════╝'
  printf '\e[38;5;240m%s\e[0m\n' '    J A H S E H   D W A Y N E   O N F R O Y'
  printf '\e[38;5;240m%s\e[0m\n' '             1 9 9 8   —   2 0 1 8'
  if [[ $XXX_BANNER_CMDS == 1 ]]; then
    _xxx_cmds
  fi
  if [[ $XXX_BANNER_QUOTES == 1 ]]; then
    typeset -a quotes=(
      "Who am I? Someone that's afraid to let go.  — SAD!"
      "I spoke to the devil in Miami, he said everything would be fine."
      "Everybody dies in their nightmares."
      "I don't wanna do this anymore."
      "Revenge."
      "Be kind to all beings — this life is nothing but a short dream."
    )
    local -i q=$(( RANDOM % ${#quotes} + 1 ))
    print
    printf '\e[2;3;38;5;240m      ──  %s  ──\e[0m\n' "${quotes[$q]}"
  fi
  print
}

# ---------- ejra: dar shoroo faghat derakht + quote (ba fazaye typing) ----------
_xxx_banner
}
