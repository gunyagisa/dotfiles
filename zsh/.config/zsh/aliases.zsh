alias ll='ls -lh'
alias la='ls -lah'
if (( $+commands[eza] )); then
  alias ll='eza -lh --git'
  alias la='eza -lah --git'
  alias lt='eza --tree --level=2'
fi
(( $+commands[nvim] )) && alias vim=nvim
(( $+commands[lazygit] )) && alias lg=lazygit
