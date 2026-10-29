set -l path $HOME/.orbstack/shell/init2.fish
if test -f $path
    # orbstack
    source $path || :
end
