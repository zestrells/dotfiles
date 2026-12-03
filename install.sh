#!/usr/bin/env bash
# Set up (or re-sync) this Mac from ~/.dotfiles. Safe to run again: every step
# skips what's already done.
#
#   ./install.sh                                   # personal machine
#   ./install.sh --workspace openspace             # also enable a work workspace
#   ./install.sh --computer-name "Zachary's Mac mini" --timezone America/New_York
#
# Options:
#   --workspace NAME       enable workspaces/NAME (see workspaces/README.md)
#   --computer-name NAME   rename the Mac (default: keep current name)
#   --timezone TZ          e.g. America/New_York (default: keep current)
#   --skip-brew            don't run brew bundle
#   --skip-macos           don't apply .macos defaults
#   -h, --help

set -euo pipefail

DOTFILES="$HOME/.dotfiles"
WORKSPACE=""
COMPUTER_NAME=""
TIMEZONE=""
SKIP_BREW=0
SKIP_MACOS=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace)     WORKSPACE="${2:?--workspace needs a name}"; shift 2 ;;
    --computer-name) COMPUTER_NAME="${2:?--computer-name needs a value}"; shift 2 ;;
    --timezone)      TIMEZONE="${2:?--timezone needs a value}"; shift 2 ;;
    --skip-brew)     SKIP_BREW=1; shift ;;
    --skip-macos)    SKIP_MACOS=1; shift ;;
    -h|--help)       sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $1 (see --help)" >&2; exit 1 ;;
  esac
done

step() { printf '\n\033[1;34m==>\033[0m \033[1m%s\033[0m\n' "$*"; }
info() { printf '    %s\n' "$*"; }
warn() { printf '\033[1;33m    ! %s\033[0m\n' "$*"; }

# Symlink $1 (in the repo) to $2, backing up anything that's already there.
link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
    info "ok      $dest"
    return
  fi
  if [[ -e "$dest" || -L "$dest" ]]; then
    local backup
    backup="$dest.backup-$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    info "backup  $dest -> $backup"
  fi
  ln -s "$src" "$dest"
  info "linked  $dest -> $src"
}

# The repo must live at ~/.dotfiles (.zshrc and .gitconfig refer to it).
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ "$REPO" != "$DOTFILES" ]]; then
  if [[ -e "$DOTFILES" ]]; then
    echo "$DOTFILES exists but this repo is at $REPO. Move it to $DOTFILES first." >&2
    exit 1
  fi
  ln -s "$REPO" "$DOTFILES"
  info "linked  $DOTFILES -> $REPO"
fi
cd "$DOTFILES"

# ── Homebrew ─────────────────────────────────────────────────────────────────
step "Homebrew"
if ! command -v brew >/dev/null && [[ ! -x /opt/homebrew/bin/brew ]]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
touch "$HOME/.zprofile"
# shellcheck disable=SC2016  # written literally into .zprofile
grep -q 'brew shellenv' "$HOME/.zprofile" || echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> "$HOME/.zprofile"
info "$(brew --version | head -1)"

# ── Oh My Zsh ────────────────────────────────────────────────────────────────
step "Oh My Zsh"
if [[ -d "$HOME/.oh-my-zsh" ]]; then
  info "already installed"
else
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# ── Symlinks ─────────────────────────────────────────────────────────────────
step "Symlinks"
link "$DOTFILES/.zshrc"        "$HOME/.zshrc"
link "$DOTFILES/.gitconfig"    "$HOME/.gitconfig"
link "$DOTFILES/starship.toml" "$HOME/.config/starship.toml"

# ── Packages ─────────────────────────────────────────────────────────────────
if [[ $SKIP_BREW -eq 0 ]]; then
  step "Brewfile"
  # Homebrew 5+ only loads formulae from third-party taps you trust
  brew tap johanhaleby/kubetail >/dev/null 2>&1 || true
  brew trust johanhaleby/kubetail >/dev/null 2>&1 || true
  # `mas` installs need a password prompt; run this script from a real terminal for those
  brew bundle --file "$DOTFILES/Brewfile" || warn "some Brewfile entries failed; see output above"

  if ! command -v tflint >/dev/null && command -v go >/dev/null; then
    info "installing tflint with go install"
    go install github.com/terraform-linters/tflint@latest 2>&1 | grep -v "^go: downloading" || true
  fi

  if command -v fnm >/dev/null && ! grep -qv system <<<"$(fnm list 2>/dev/null)"; then
    info "installing Node LTS with fnm"
    if ! { fnm install --lts && fnm default lts-latest; }; then warn "fnm install failed"; fi
  fi
fi

# ── SSH key + GitHub ─────────────────────────────────────────────────────────
step "SSH key and GitHub"
KEY="$HOME/.ssh/id_ed25519"
mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
if [[ -f "$KEY" ]]; then
  info "key exists: $KEY"
else
  ssh-keygen -t ed25519 -C "$(whoami)@$(scutil --get LocalHostName 2>/dev/null || hostname -s)" -f "$KEY"
fi

if [[ ! -f "$HOME/.ssh/config" ]]; then
  cat > "$HOME/.ssh/config" <<'EOF'
Host github.com
  IdentityFile ~/.ssh/id_ed25519
  IdentitiesOnly yes

Host *
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile ~/.ssh/id_ed25519
EOF
  chmod 600 "$HOME/.ssh/config"
  info "wrote ~/.ssh/config"
fi
ssh-keyscan -t ed25519 github.com 2>/dev/null | while read -r line; do
  grep -qxF "$line" "$HOME/.ssh/known_hosts" 2>/dev/null || echo "$line" >> "$HOME/.ssh/known_hosts"
done

# allowed_signers lets `git log --show-signature` verify your own SSH-signed commits
EMAIL="$(git config --file "$DOTFILES/.gitconfig" user.email)"
SIGNER="$EMAIL namespaces=\"git\" $(cut -d' ' -f1,2 "$KEY.pub")"
grep -qxF "$SIGNER" "$HOME/.ssh/allowed_signers" 2>/dev/null || echo "$SIGNER" >> "$HOME/.ssh/allowed_signers"

if command -v gh >/dev/null; then
  if ! gh auth status >/dev/null 2>&1; then
    gh auth login --hostname github.com --git-protocol ssh --web --skip-ssh-key \
      --scopes admin:public_key,admin:ssh_signing_key
  fi
  PUB="$(cut -d' ' -f2 "$KEY.pub")"
  TITLE="$(scutil --get ComputerName 2>/dev/null || hostname -s)"
  for type in authentication signing; do
    endpoint="user/keys"; [[ $type == signing ]] && endpoint="user/ssh_signing_keys"
    existing="$(gh api "$endpoint" --jq '.[].key' 2>/dev/null || true)"
    if [[ "$existing" == *"$PUB"* ]]; then
      info "GitHub $type key: already added"
    else
      if gh ssh-key add "$KEY.pub" --title "$TITLE" --type "$type"; then
        info "GitHub $type key: added"
      else
        warn "couldn't add $type key to GitHub"
      fi
    fi
  done
else
  warn "gh not installed; add $KEY.pub to GitHub manually"
fi

# ── Workspace (opt-in) ───────────────────────────────────────────────────────
if [[ -n "$WORKSPACE" ]]; then
  step "Workspace: $WORKSPACE"
  WS="$DOTFILES/workspaces/$WORKSPACE"
  if [[ ! -d "$WS" ]]; then
    cp -R "$DOTFILES/workspaces/example" "$WS"
    info "created $WS from example (gitignored; fill it in)"
  fi
  echo "$WORKSPACE" > "$DOTFILES/workspaces/.current"
  mkdir -p "$HOME/code/$WORKSPACE"
  info "projects dir: ~/code/$WORKSPACE"
  if [[ -f "$WS/Brewfile" && $SKIP_BREW -eq 0 ]]; then
    brew bundle --file "$WS/Brewfile" || warn "some workspace Brewfile entries failed"
  fi
fi
mkdir -p "$HOME/code"

# ── macOS defaults ───────────────────────────────────────────────────────────
if [[ $SKIP_MACOS -eq 0 ]]; then
  step "macOS defaults"
  COMPUTER_NAME="$COMPUTER_NAME" TIMEZONE="$TIMEZONE" bash "$DOTFILES/.macos"
fi

step "Done"
info "Open a new terminal (or run: exec zsh)."
