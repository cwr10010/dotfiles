# keep a venv active everywhere: use "default" as pyenv global,
# unless a global version has already been chosen (pyenv local still wins)
if status is-interactive; and type -q pyenv
    set -l root (pyenv root)
    if test -d $root/versions/default; and begin
            not test -f $root/version; or test (cat $root/version) = system
        end
        pyenv global default
    end
end
