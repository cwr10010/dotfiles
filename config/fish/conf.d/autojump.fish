# replaces the omf packages autojump and fzf-autojump
for f in /opt/homebrew/share/autojump/autojump.fish /usr/local/share/autojump/autojump.fish /usr/share/autojump/autojump.fish
    if test -f $f
        source $f
        break
    end
end

if status is-interactive; and type -q autojump; and type -q fzf
    function fzf_autojump -d "pick an autojump directory with fzf"
        set -l dir (autojump -s | awk -F'\t' '$2 ~ /^\//{print $2}' | fzf --tac --no-sort --height 40%)
        and cd $dir
        commandline -f repaint
    end
    bind \eH fzf_autojump
end
