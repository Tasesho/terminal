#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
backup_root="${XDG_STATE_HOME:-$HOME/.local/state}/terminal-settings-backups/$(date +%Y%m%d-%H%M%S)"
backed_up=0

link_config() {
    local source="$1" target="$2"
    mkdir -p -- "$(dirname -- "$target")"

    if [[ -L "$target" && "$(readlink -f -- "$target" 2>/dev/null || true)" == "$source" ]]; then
        printf 'Already linked: %s\n' "$target"
        return
    fi

    if [[ -e "$target" || -L "$target" ]]; then
        local backup="$backup_root/${target#"$HOME"/}"
        mkdir -p -- "$(dirname -- "$backup")"
        mv -- "$target" "$backup"
        backed_up=1
        printf 'Backed up: %s -> %s\n' "$target" "$backup"
    fi

    ln -s -- "$source" "$target"
    printf 'Linked: %s -> %s\n' "$target" "$source"
}

link_config "$repo_dir/config/fish/config.fish" "$config_home/fish/config.fish"
link_config "$repo_dir/config/alacritty/alacritty.toml" "$config_home/alacritty/alacritty.toml"
link_config "$repo_dir/config/fastfetch/config.jsonc" "$config_home/fastfetch/config.jsonc"
link_config "$repo_dir/config/fastfetch/logo2.txt" "$config_home/fastfetch/logo2.txt"
link_config "$repo_dir/config/starship.toml" "$config_home/starship.toml"
link_config "$repo_dir/config/bat/config" "$config_home/bat/config"
link_config "$repo_dir/config/bat/themes/Catppuccin Mocha.tmTheme" "$config_home/bat/themes/Catppuccin Mocha.tmTheme"

if (( backed_up )); then
    printf '\nPrevious files are saved under: %s\n' "$backup_root"
fi

printf '\nDone. Install the prerequisite programs and fonts listed in README.md separately.\n'
