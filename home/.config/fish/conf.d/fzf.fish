if not status is-interactive
    exit
end

function _fzf_search_history
    if test -z "$fish_private_mode"
        builtin history merge
    end

    # A tab hides the boundary between timestamp and command
    set -l commands (
        builtin history --null --show-time=(set_color brblack)"%d-%m %H:%M:%S"(set_color normal)\t |
        fzf --read0 --print0 --multi --scheme=history \
            --delimiter=\t --nth=2.. \
            --query=(commandline) \
            --with-shell='fish -c' \
            --preview="string replace --regex '^[^\t]*\t' '' -- {} | fish_indent --ansi" \
            --preview-window=bottom:3:wrap |
        string split0 |
        string replace --regex '^[^\t]*\t' ''
    )

    if test -n "$commands"
        commandline --replace -- $commands
    end
    commandline --function repaint
end

function _fzf_search_files
    set -l files (
        fd --color=always |
        fzf --multi --ansi \
            --query=(commandline --current-token) \
            --with-shell='fish -c' \
            --preview='if test -d {}; ls -A {}; else; bat --color=always --style=numbers {}; end'
    )

    if test -n "$files"
        commandline --current-token --replace -- (string escape -- $files | string join ' ')
    end
    commandline --function repaint
end

for mode in default insert
    bind -M $mode ctrl-r _fzf_search_history
    bind -M $mode ctrl-t _fzf_search_files
end
