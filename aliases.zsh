# Loaded by Oh My Zsh (ZSH_CUSTOM=$DOTFILES).
# Workspace-specific aliases go in workspaces/<name>/aliases.zsh.

# Shortcuts
alias copyssh="pbcopy < $HOME/.ssh/id_ed25519.pub"
alias reloadshell="exec zsh"
alias reloaddns="dscacheutil -flushcache && sudo killall -HUP mDNSResponder"
alias ll="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin/ls -AhlFo --color --group-directories-first"
alias shrug="echo '¯\_(ツ)_/¯' | pbcopy"

# Directories
alias dotfiles="cd $DOTFILES"
alias library="cd $HOME/Library"
alias projects="cd $HOME/code"

# CLI
alias tf="tofu"

# Network (macOS)
alias get-ports="sudo lsof -nP -iTCP -sTCP:LISTEN"
alias get-router="route -n get default | awk '/gateway/ {print \$2}'"
alias get-ip="ipconfig getifaddr en0 || ipconfig getifaddr en1"
alias get-public-ip="curl -fsS https://ifconfig.me; echo"
