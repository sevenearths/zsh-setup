# zsh-setup

Personal Oh My Zsh configuration.

## Prerequisites

- [Oh My Zsh](https://ohmyz.sh/)
- [Homebrew](https://brew.sh/) (used for `fzf` and general tooling)

Install Oh My Zsh if needed:

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

## Installation

Copy or symlink the files from this repo into your home directory:

| Repo file | Install location |
|-----------|------------------|
| `.zshrc` | `~/.zshrc` |
| `personal.zsh-theme` | `~/.oh-my-zsh/themes/personal.zsh-theme` |

Example using symlinks (adjust the repo path):

```sh
ln -sf ~/projects/personal/zsh-setup/.zshrc ~/.zshrc
ln -sf ~/projects/personal/zsh-setup/personal.zsh-theme ~/.oh-my-zsh/themes/personal.zsh-theme
```

Reload your shell:

```sh
source ~/.zshrc
```

The theme is selected in `.zshrc` via `ZSH_THEME="personal"`.

## Plugins

Most plugins in `.zshrc` ship with Oh My Zsh and work once Oh My Zsh is installed. Two are third-party and must be cloned into the custom plugins directory.

### Bundled (no extra install)

These are included in `$ZSH/plugins/`:

- `git`
- `docker`
- `docker-compose`
- `pip`
- `python`
- `aws`
- `postgres`
- `z`
- `fzf`

### Third-party (install manually)

Clone these into `~/.oh-my-zsh/custom/plugins/`:

```sh
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

`zsh-syntax-highlighting` should stay near the end of the `plugins` array (as it is now) so it loads after other plugins.

### fzf

The `fzf` plugin expects the `fzf` binary from Homebrew:

```sh
brew install fzf
```

`.zshrc` sets `FZF_BASE` from `brew --prefix fzf`.

### Optional: direnv

`direnv` is commented out in `.zshrc`. To enable it, install direnv and uncomment the plugin line:

```sh
brew install direnv
```

## Other dependencies

`.zshrc` also configures:

- **pyenv** — install separately if you use Python version management
- **API keys** — replace the `OPENROUTER_API_KEY` and `OPENAI_API_KEY` placeholders with your own values (or remove those lines)
