# Environment Variables

RIN=662128785

#export PWR_CFG_DIR=/sys/class/power_supply/

NIRI_KDL=~/.config/niri/config.kdl

# Aliases

alias eb='exec bash'

DPSFMT='table {{.Names}}\t{{.Image}}\t{{.CreatedAt}}\t{{.Status}}\t{{.Ports}}'
alias dps='docker ps --format $DPSFMT'

alias si='sudo -i'

alias d='clear ; ckhyfetch'

alias pf='prideful'

alias v='vi'

alias bap='bat -p'

alias pg='ps aux | grep -i'

alias g='git'

# Package & software update
alias ciua='cargo install-update -a'
alias sdu='sudo dnf up'
alias sduy='sudo dnf up -y'
alias fpu='flatpak update'
alias fpuy='flatpak update -y'
alias brup='brew upgrade'
alias brcl='brew cleanup'
alias brul='brup && brcl'

alias y='yazi'

# bc calculator
alias bc='bc -l'
alias bcl='\bc'

# Wayland clipboard
alias wlc='wl-copy'
alias wlp='wl-paste'

alias tree='tree --gitignore'

# TUI aliases
alias btui='bluetui'
alias wtui='wallflow tui'

# grep
alias grep='grep --color=auto'
alias fgrep='grep -F --color=auto'
alias egrep='grep -E --color=auto'

# ls
alias l='ls'
alias l.='ls -d .* --color=auto'
alias la='ls -A'
alias ll='ls -l'
alias lla='ls -lA'
alias ls='ls --color=auto'

# Node.js
alias nr='npm run'
alias nrd='nr dev'
alias nrs='npm start'

# Command history
alias lc='fc -ln -1 | sed "s/^[ \t]*//;s/[ \t\n]*$//"'
alias clc='lc | wl-copy'

# Edit shell configs
alias vialias='vi ~/.bash_aliases'
alias viprofile='vi ~/.bash_profile'
alias virc='vi ~/.bashrc'
alias vifn='vi ~/.bash_funcs'
alias src='source ~/.bash_profile'

# Niri
alias vnk='vi ~/.config/niri/config.kdl'
alias cnk='code ~/.config/niri/config.kdl'
alias nv='niri validate'
alias nms='niri msg windows'

# Sysfetch
alias gayfetch='hyfetch -p rainbow'
alias ff='fastfetch'

# ThinkPad fetch
ascii_path=~/bin/ascii-logos-uwu/color/ibm-twinkpad-h.txt
ascii_colors=('#FFFFFF' '#55CDFD' '#F6AAB7')
alias tpfetch="neowofetch --ascii $ascii_path --ascii_colors ${ascii_colors[@]}"

# Git
alias gc='git clone'
alias ghc='gh repo clone'

# Misc. Env

export DO_NOT_TRACK=1
export HOMEBREW_NO_ENV_HINTS=1
