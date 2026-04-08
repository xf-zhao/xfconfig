## `zsh` and plugins

1. Install `zsh`

```bash
# MacOS
brew install zsh

# Ubuntu
sudo apt install zsh
```

2. Install `oh-my-zsh`

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

3. Plugins

- Install plugin bins for `zsh-autosuggestions`, `zsh-autocomplete`, `zsh-syntax-highlighting` and `fast-syntax-highlighting`

```bash
git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone --depth 1 https://github.com/marlonrichert/zsh-autocomplete.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autocomplete
git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone --depth 1 https://github.com/zdharma-continuum/fast-syntax-highlighting.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/fast-syntax-highlighting
```

- Replace the following line -> plugins=() original setting w/o plugins

```bash
plugins=(git zsh-autosuggestions zsh-syntax-highlighting fast-syntax-highlighting zsh-autocomplete)
```


## `fzf`

- Append the following at the end of the `.zshrc` file

```bash
# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)
bindkey '^T' transpose-chars
# use C-x C-f for file (emacs style)
bindkey '^X^F' fzf-file-widget
# tmux-sessionizer
export PATH="$HOME/.local/scripts:$PATH"
# eval "$(zoxide init zsh)"
# use `cd` instead of `z`
eval "$(zoxide init --cmd cd zsh)"

alias py=python
alias pym="python -m"
alias y=yazi
alias s=source
alias ta="tmux attach"
alias v=vim

```


# Visual

## [starship](https://github.com/starship/starship)

1. Install 

```bash
# MacOS and Linux
curl -sS https://starship.rs/install.sh | sh
```

2. Setup with `zsh`
Append the following line to the end of `~/.zshrc`

```bash
eval "$(starship init zsh)"
```

3. One-time run to configure a new theme ["gruvbox-rainbow"](https://starship.rs/presets/gruvbox-rainbow)

```bash
starship preset gruvbox-rainbow -o ~/.config/starship.toml
```


# Tmux

## Basic Configs

Soft-link the `dot_tmux.conf` to `~/.tmux.conf`

```bash
ln -s dot_tmux.conf ~/.tmux.conf
```

## Quick Tmux Session script

```bash
# Soft-link if not exists
ln -s $(pwd)/scripts ~/.local/scripts
# Run `ts` script *at* any path or *with* any path (arg)
ts
```

