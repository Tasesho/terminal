# Terminal settings

Portable configuration for Fish, Alacritty, Fastfetch, Starship, and bat. The files in `config/` are the source of truth; `install.sh` links them into `~/.config` and moves any existing destination files to a timestamped backup under `~/.local/state/terminal-settings-backups/`.

## Install

Install the programs you want to use with your operating system's package manager, then clone this repository and run:

```sh
./install.sh
```

The installer does not install packages or change your login shell. It uses symlinks, so edits to the repository files take effect immediately. Fish and Fastfetch are optional at startup: Fish only runs Starship and Fastfetch when each command is installed.

## Prerequisites

- Fish
- Alacritty (optional terminal emulator)
- Fastfetch (optional system summary)
- Starship (prompt)
- bat (optional; Catppuccin Mocha theme included)
- JetBrainsMono Nerd Font, used by Alacritty and Starship icons

After installing the font, select it in your operating system or terminal environment if needed. Alacritty's blur option depends on compositor support. The Fastfetch configuration includes hardware, display, disk, package, and local IP modules; some modules may show less information on other operating systems.

## Portability notes

- The original Fish config sourced Garuda Linux defaults. Those system-specific defaults are not included; this repo configures the personal Starship prompt and Fastfetch startup only.
- The Fastfetch ASCII logo is included as `config/fastfetch/logo2.txt`; its config path uses `$HOME`.
- No credentials, Fish universal variables, shell history, package lists, or machine-specific system configuration belong in this repository. Review future additions before pushing publicly.
- Consider adding tmux or Zellij settings, shell aliases/functions, terminal keybindings, and a package list if you use them. Keep machine-specific secrets and host settings in local, untracked files.
