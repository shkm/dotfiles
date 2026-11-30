# Sourced for every zsh (all modes), unlike ~/.zprofile which is login-only.
. "$HOME/.config/shell/env"

if [[ -o interactive ]] && command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi
