# Portable personal Fish configuration.
# Garuda's system-wide Fish defaults are intentionally not sourced here.

if status is-interactive
    if command -q starship
        starship init fish | source
    end

    if command -q fastfetch
        fastfetch
    end
end
