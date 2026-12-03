# Workspaces

A workspace holds work-specific shell config that should **not** be in this public repo
and should **not** load on a personal machine.

```
workspaces/
  <name>/
    *.zsh        # sourced by .zshrc (aliases, env, functions)
    Brewfile     # optional, installed by install.sh
```

Enable one with:

```zsh
./install.sh --workspace <name>
```

That writes `<name>` to `workspaces/.current`, creates `~/code/<name>`, and installs
`workspaces/<name>/Brewfile` if it exists. Nothing under `workspaces/` is committed
except this README and `example/`. Copy your workspace folder over by hand (or from
your password manager) on a new work machine.

To turn a workspace off: `rm ~/.dotfiles/workspaces/.current && exec zsh`.
