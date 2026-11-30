# Disable Homebrew's vendor snippet, which activates in every fish shell;
# non-interactive shells use the shims from shell/env instead.
set -gx MISE_FISH_AUTO_ACTIVATE 0

if status is-interactive; and type -q mise
    mise activate fish | source
end
