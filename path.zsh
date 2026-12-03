# Loaded by Oh My Zsh (ZSH_CUSTOM=$DOTFILES). Adds directories to PATH once,
# and only if they exist.
add_to_path() {
  if [[ -d "$1" ]] && [[ ":$PATH:" != *":$1:"* ]]; then
    export PATH="$1:$PATH"
  fi
}

add_to_path "$HOME/go/bin"
add_to_path "$HOME/bin"
add_to_path "$HOME/.local/bin"
add_to_path "$DOTFILES/bin"
