# dotfiles

My macOS setup: zsh + Oh My Zsh + Starship, Homebrew packages, git/SSH, and macOS defaults.
Tested on macOS 27 (Apple silicon) with Homebrew 7.

## New Mac

```zsh
xcode-select --install          # git + compilers, if not already installed
git clone https://github.com/zestrells/dotfiles.git ~/.dotfiles
cd ~/.dotfiles && ./install.sh --computer-name "Zachary's Mac mini" --timezone America/New_York
```

Run it from a real terminal (Terminal.app): Homebrew casks and App Store installs prompt
for your password. `install.sh` is safe to re-run; every step skips what's already done.

It will:

1. Install Homebrew and Oh My Zsh if missing
2. Symlink `.zshrc`, `.gitconfig` and `starship.toml` (backing up anything already there)
3. `brew bundle` the [`Brewfile`](./Brewfile), install `tflint` and Node LTS
4. Create `~/.ssh/id_ed25519` if missing, sign in with `gh`, and add the key to GitHub
   for both SSH auth and commit signing
5. Apply [`.macos`](./.macos) defaults (skip with `--skip-macos`)

After that, switch the remote to SSH: `git -C ~/.dotfiles remote set-url origin git@github.com:zestrells/dotfiles.git`.

### Work machine

Work-specific config is opt-in and never committed:

```zsh
./install.sh --workspace openspace
```

See [`workspaces/README.md`](./workspaces/README.md). Without `--workspace`, nothing
work-related is created or loaded.

## What's where

| File | Purpose |
|---|---|
| `install.sh` | Bootstrap / re-sync script (`--help` for options) |
| `Brewfile` | CLI tools, apps, fonts, VS Code extensions. Crypto/Solidity and Terraform are kept commented out. |
| `.zshrc` | Shell config. Oh My Zsh with `git` and `gh` plugins, Homebrew zsh plugins, pyenv, fnm, Starship |
| `aliases.zsh`, `path.zsh` | Auto-loaded by Oh My Zsh (`ZSH_CUSTOM=$DOTFILES` sources every `*.zsh` here) |
| `starship.toml` | Prompt: git + `$` on the left, short cwd on the right, kube context when set |
| `.gitconfig` | Identity, SSH commit signing, sane defaults. Overrides go in `~/.gitconfig.local` |
| `.gitignore_global` | Global gitignore (OS/editor junk) |
| `.macos` | macOS defaults. `COMPUTER_NAME` / `TIMEZONE` env vars are optional |
| `workspaces/` | Opt-in, gitignored work config |

Machine-only shell settings go in `~/.zshrc.local`; it's sourced last and isn't tracked.

## Notes

- Third-party Homebrew taps need `brew trust` (Homebrew 5+). `install.sh` trusts the ones the Brewfile uses.
- If a cask fails with `chgrp ... Operation not permitted`, give your terminal **App Management**
  access in System Settings → Privacy & Security.
- `.macos` skips Safari/Mail settings: those apps are sandboxed and need Full Disk Access.

`.macos` started from [Mathias Bynens' dotfiles](https://github.com/mathiasbynens/dotfiles/blob/master/.macos).
The repo started as a fork of [driesvints/dotfiles](https://github.com/driesvints/dotfiles).
