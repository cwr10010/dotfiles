# replaces the omf package keychain
if status is-interactive; and type -q keychain
    env SHELL=(status fish-path) keychain --eval --quiet | source
end
