# ~/.zshrc — symlinked from ~/.dotfiles/.zshrc by install.sh.
# Homebrew's shellenv lives in ~/.zprofile (install.sh adds it).
# Machine-only settings go in ~/.zshrc.local (not in git).

export DOTFILES="$HOME/.dotfiles"
export ZSH="$HOME/.oh-my-zsh"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# ── History ──────────────────────────────────────────────────────────────────
HISTFILE=$HOME/.zhistory
HISTSIZE=50000
SAVEHIST=50000
HIST_STAMPS="dd/mm/yyyy"
setopt APPEND_HISTORY SHARE_HISTORY EXTENDED_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt NO_BEEP

# ── Oh My Zsh ────────────────────────────────────────────────────────────────
# The prompt is Starship, so no OMZ theme. ZSH_CUSTOM=$DOTFILES makes OMZ source
# every $DOTFILES/*.zsh file (aliases.zsh, path.zsh). OMZ also runs compinit.
ZSH_THEME=""
ZSH_CUSTOM=$DOTFILES
plugins=(git gh)
source $ZSH/oh-my-zsh.sh

# ── Plugins (installed by Homebrew) ──────────────────────────────────────────
_brew_share="${HOMEBREW_PREFIX:-/opt/homebrew}/share"
for _p in zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search; do
  [[ -r $_brew_share/$_p/$_p.zsh ]] && source $_brew_share/$_p/$_p.zsh
done
unset _p

# Up/down arrows search history for what's already typed
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey -M vicmd 'k' history-substring-search-up
bindkey -M vicmd 'j' history-substring-search-down

# ── Tools ────────────────────────────────────────────────────────────────────
export GPG_TTY=$(tty)                                  # pinentry for pass / git-crypt
export OCI_CLI_SUPPRESS_FILE_PERMISSIONS_WARNING=True  # Oracle Cloud CLI

export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null && eval "$(pyenv init - zsh)"
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"

# Google Cloud SDK (if installed with `brew install --cask gcloud-cli`)
for _f in path completion; do
  [[ -r $_brew_share/google-cloud-sdk/$_f.zsh.inc ]] && source $_brew_share/google-cloud-sdk/$_f.zsh.inc
done
unset _f _brew_share

# ── Workspace (opt-in) ───────────────────────────────────────────────────────
# `install.sh --workspace <name>` writes the name to workspaces/.current.
# Nothing is loaded when that file doesn't exist (personal machine).
if [[ -r $DOTFILES/workspaces/.current ]]; then
  export DOTFILES_WORKSPACE="$(<$DOTFILES/workspaces/.current)"
  for _f in $DOTFILES/workspaces/$DOTFILES_WORKSPACE/*.zsh(N); do source $_f; done
  unset _f
fi

[[ -r $HOME/.zshrc.local ]] && source $HOME/.zshrc.local

# ── Prompt ───────────────────────────────────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"
