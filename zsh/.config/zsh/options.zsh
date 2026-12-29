setopt auto_cd no_beep interactive_comments
if (( $+commands[nvim] )); then
  export EDITOR="${EDITOR:-nvim}"
fi
