# 20-aliases.zsh — curated alias set (universal + Debian/Kali + git)

# --- listing & reading ---------------------------------------------------------
alias ls='ls --color=auto'
alias ll='ls -alFh'
alias la='ls -A'
alias l='ls -CF'
alias lsize='du -h --max-depth=1 2>/dev/null | sort -h'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias df='df -h'
alias free='free -h'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

# --- safety nets (plain rm/cp/mv always available via \rm) ---------------------
alias cp='cp -i'
alias mv='mv -i'
alias ln='ln -i'

# --- navigation ------------------------------------------------------------------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
alias home='cd ~'
alias work='cd ~/Projects 2>/dev/null || cd ~/projects 2>/dev/null || cd ~'

# --- apt / dpkg (Debian, Kali, Ubuntu) -------------------------------------------
alias aptu='sudo apt update'
alias aptg='sudo apt update && sudo apt full-upgrade'
alias apti='sudo apt install'
alias aptr='sudo apt remove'
alias aptf='apt-file search'
alias debclean='sudo apt clean'
alias verinstalled='dpkg -l | grep -i'

# --- systemd service shortcuts -----------------------------------------------------
alias sc='systemctl'
alias scs='systemctl status'
alias scstart='systemctl start'
alias scstop='systemctl stop'
alias screstart='systemctl restart'
alias scfail='journalctl -p 3 -xb'

# --- git -----------------------------------------------------------------------------
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit'
alias gcm='git commit -m'
alias gpl='git pull --ff-only'
alias gps='git push'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -15'
alias gclean='git clean -fd'

# --- Kali-flavoured shortcuts -----------------------------------------------------------
alias ports='zk_ports'
alias myip='zk_myip'
alias serve='zk_serve'
alias weather='zk_weather'
alias sysinfo='zk_sysinfo'
alias themes='zk_list_themes'

# "full" profile: shortcuts the toolkit helpers + quick recon reads
zk_profile_allows full && alias findsuid='sudo find / -xdev -perm -4000 -type f -print 2>/dev/null'
zk_profile_allows full && alias portsall='sudo ss -tulpn'
zk_profile_allows full && alias updatedb='sudo updatedb'
zk_profile_allows full && alias locate='plocate 2>/dev/null || locate'

# vim: ft=zsh
