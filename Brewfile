# Brewfile — install with `brew bundle --file ~/.dotfiles/Brewfile`
# Workspace-specific extras live in workspaces/<name>/Brewfile (opt-in, gitignored).
#
# Third-party taps must be trusted under Homebrew 5+: install.sh runs `brew trust` for these.

# Taps
tap "johanhaleby/kubetail"
# tap "ethereum/ethereum"

# ── Shell ────────────────────────────────────────────────────────────────────
brew "starship"                        # prompt (config: starship.toml)
brew "zsh-autosuggestions"
brew "zsh-history-substring-search"
brew "zsh-syntax-highlighting"

# ── Core CLI ─────────────────────────────────────────────────────────────────
brew "bash"                            # latest Bash (macOS ships 3.2)
brew "coreutils"                       # GNU ls etc. (used by `ll` alias)
brew "ffmpeg"
brew "gh"
brew "git"
brew "gnupg"                           # needed by pass / git-crypt
brew "grep"
brew "httpie"
brew "jq"
brew "mas"                             # Mac App Store CLI
brew "parallel"
brew "pkgconf"                         # was pkg-config
brew "shellcheck"

# ── Languages ────────────────────────────────────────────────────────────────
brew "fnm"                             # Node version manager (`fnm install --lts`)
brew "go"
brew "pyenv"
brew "yarn"

# ── Cloud / infra ────────────────────────────────────────────────────────────
brew "awscli"
brew "okta-aws-cli"
brew "opentofu"
# brew "hashicorp/tap/terraform"       # BSL, not in homebrew-core; needs `tap "hashicorp/tap"` + `brew trust hashicorp/tap`
# brew "tfswitch"                      # Terraform version switcher (homebrew-core)
brew "terraform-docs"
brew "terragrunt"
brew "trivy"                           # replaces tfsec (`trivy config .`)
# tflint is not in Homebrew any more; install.sh runs `go install` for it

# ── Kubernetes ───────────────────────────────────────────────────────────────
brew "argocd"
brew "chart-testing"
brew "helm"
brew "istioctl"
brew "johanhaleby/kubetail/kubetail"   # tail logs from many pods (core `kubetail` is a different tool)
brew "kubeconform"
brew "kubectx"
brew "kubeseal"

# ── Lint / validation ────────────────────────────────────────────────────────
brew "pre-commit"
brew "yamale"
brew "yamllint"

# ── Security / secrets ───────────────────────────────────────────────────────
brew "bitwarden-cli"
brew "git-crypt"
brew "pass"
brew "pinentry-mac"
brew "ykman"

# ── Misc ─────────────────────────────────────────────────────────────────────
brew "hugo"
brew "tailscale"

# ── Crypto / Solidity (verified installable 2026-12-03; uncomment to use) ────
# brew "kubo"                          # IPFS (was `ipfs`)
# brew "solidity", link: false

# ── Apps ─────────────────────────────────────────────────────────────────────
cask "bitwarden"
cask "docker-desktop"                  # includes the docker CLI
cask "figma"
cask "firefox"
cask "github"                          # GitHub Desktop
cask "google-chrome"
cask "httpie-desktop"
cask "imageoptim"
cask "slack"
cask "spotify"
cask "the-unarchiver"
cask "visual-studio-code"
cask "zoom"
# cask "discord"
# cask "telegram-desktop"

# Quick Look
cask "qlmarkdown"

# Fonts
cask "font-open-sans"
cask "font-roboto"
cask "font-source-code-pro"
cask "font-source-code-pro-for-powerline"
cask "font-source-sans-3"
cask "font-source-serif-4"
# cask "font-lato"                     # upstream download returns 403 (2026-12-03)

# ── Mac App Store (needs App Store sign-in; run from a real terminal) ────────
mas "Giphy Capture", id: 668208984
mas "Speedtest", id: 1153157709
# Keynote and Numbers ship with macOS 27 ("Creator Studio" editions)

# ── VS Code ──────────────────────────────────────────────────────────────────
vscode "aaron-bond.better-comments"
vscode "coder.coder-remote"
vscode "esbenp.prettier-vscode"
vscode "github.vscode-github-actions"
vscode "jebbs.plantuml"
vscode "ms-azuretools.vscode-docker"
vscode "ms-kubernetes-tools.vscode-kubernetes-tools"
vscode "ms-python.debugpy"
vscode "ms-python.isort"
vscode "ms-python.python"
vscode "ms-python.vscode-pylance"
vscode "ms-toolsai.jupyter"
vscode "ms-toolsai.jupyter-keymap"
vscode "ms-toolsai.jupyter-renderers"
vscode "ms-toolsai.vscode-jupyter-cell-tags"
vscode "ms-toolsai.vscode-jupyter-slideshow"
vscode "ms-vscode-remote.remote-containers"
vscode "ms-vscode-remote.remote-ssh"
vscode "ms-vscode-remote.remote-ssh-edit"
vscode "ms-vscode.makefile-tools"
vscode "ms-vscode.remote-explorer"
vscode "opentofu.vscode-opentofu"
vscode "redhat.vscode-yaml"
vscode "shakram02.bash-beautify"
vscode "tim-koehler.helm-intellisense"
vscode "tintinweb.graphviz-interactive-preview"
vscode "tintinweb.vscode-inline-bookmarks"
# Themes
vscode "enkia.enki-vscode-theme"
vscode "monokai.theme-monokai-pro-vscode"
vscode "mvllow.rose-pine"
vscode "zhuangtongfa.material-theme"
# Solidity (uncomment with the crypto section above)
# vscode "tintinweb.solidity-visual-auditor"
# vscode "tintinweb.vscode-ethover"
# vscode "tintinweb.vscode-solidity-flattener"
# vscode "tintinweb.vscode-solidity-language"
