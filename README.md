# dotfiles

My dotfiles for [Zsh](zsh/.zshrc), [Neovim](nvim/.config/nvim), and
[tmux](tmux/.tmux.conf). I use one tmux session per project and one window
per Git worktree. [Starship](starship/.config/starship.toml), Neovim, and tmux
share the Tokyo Night palette.

## Prerequisites

- Git and Zsh.
- Homebrew and its system dependencies, with `brew` on your `PATH`.
  See the [Homebrew setup guide](https://docs.brew.sh/Homebrew-on-Linux).

Use a Nerd Font if you want the prompt and dashboard icons.

## Install

Move any existing `~/.config/nvim/init.vim` aside, then run the [installer](install.sh)
from the repository root.

```sh
./install.sh
```

Homebrew installs missing tools from the [Brewfile](Brewfile) and their
dependencies, including tmux. GNU Stow links the configuration files into
your home directory. If Stow reports a conflict, review the file and move it
aside before retrying. Then open a new Zsh session.

## Configuration

| Tool | Linked location | Settings |
| --- | --- | --- |
| Zsh | `~/.zshrc`, `~/.config/zsh/` | History, completion, aliases, and integration with fzf and zoxide |
| Starship | `~/.config/starship.toml` | Tokyo Night prompt with the current directory and Git status |
| Neovim | `~/.config/nvim/` | Lua settings, keymaps, plugins, completion, and `clangd` when available |
| tmux | `~/.tmux.conf` | Status bar, mouse support, and workmux shortcuts |
| workmux | `~/.config/workmux/config.yaml`, `~/.local/bin/wm-project`, `~/.local/bin/wm-task` | Worktree windows, dashboard and sidebar settings, and commands to open project sessions and worktrees |
