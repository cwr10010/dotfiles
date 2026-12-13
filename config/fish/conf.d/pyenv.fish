set -gx PYENV_ROOT $HOME/.pyenv
test -d $PYENV_ROOT/bin; and fish_add_path -gP $PYENV_ROOT/bin
if type -q pyenv
    pyenv init - fish | source
    if pyenv commands | string match -q virtualenv-init
        pyenv virtualenv-init - fish | source
    end
end
