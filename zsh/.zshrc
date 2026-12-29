typeset -U path fpath
if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
fi
path=("$HOME/.local/bin" $path)
export PATH

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
fi

for module in options history completions aliases; do
  source "$HOME/.config/zsh/$module.zsh"
done
unset module

if [[ -o zle && -t 0 && $TERM != dumb ]] && (( $+commands[fzf] )) && fzf --help | grep -q -- "--zsh"; then
  source <(fzf --zsh)
fi
if [[ -t 0 && $TERM != dumb ]] && (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi
if [[ -o zle && -t 0 && $TERM != dumb ]] && (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
