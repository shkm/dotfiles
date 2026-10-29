set fish_plugins_path ~/.local/share/fish-plugins

# Disable greeting
set -U fish_greeting

function fish_title
    basename (pwd)
end

# A place to put transient settings that shouldn't be versioned
if test -f $HOME/.transient/fish.fish
    source $HOME/.transient/fish.fish
end
