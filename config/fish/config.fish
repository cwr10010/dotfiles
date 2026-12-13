starship init fish | source

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/carsten/.lmstudio/bin
# End of LM Studio CLI section

if status is-interactive; and functions -q fzf_configure_bindings
    fzf_configure_bindings --directory=\cf --variables=\cv --processes=\cp --git_status=\cg
end
