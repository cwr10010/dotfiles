# Added by LM Studio CLI (lms)
fish_add_path -gPa $HOME/.lmstudio/bin
# End of LM Studio CLI section

if status is-interactive; and functions -q fzf_configure_bindings
    fzf_configure_bindings --directory=\cf --variables=\cv --processes=\cp --git_status=\cg
end
