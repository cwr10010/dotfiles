# replaces fish_user_paths from the formerly tracked fish_variables
for brew in /opt/homebrew/bin/brew /usr/local/bin/brew
    if test -x $brew
        $brew shellenv fish | source
        set -l ruby ($brew --prefix)/opt/ruby/bin
        test -d $ruby; and fish_add_path -gP $ruby
        break
    end
end
