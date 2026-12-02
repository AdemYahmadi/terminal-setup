# Terminal setup

My personal terminal: **kitty** + **zsh**

## What's inside

| Tool                                                                            | What it does                                | Config                     |
| ------------------------------------------------------------------------------- | ------------------------------------------- | -------------------------- |
| [kitty](https://sw.kovidgoyal.net/kitty/)                                       | Terminal emulator (Gruvbox Dark Hard theme) | `configs/kitty/`           |
| [SauceCodePro Nerd Font](https://www.nerdfonts.com)                             | Font with icons for prompt, eza, tab bar    | –                          |
| [Oh My Zsh](https://ohmyz.sh)                                                   | zsh framework                               | `configs/zshrc`            |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k)                       | Prompt theme                                | `configs/p10k.zsh`         |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)         | Grey suggestions from history               | –                          |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Colours commands as you type                | –                          |
| [eza](https://github.com/eza-community/eza)                                     | `ls` replacement with icons                 | aliases in `configs/zshrc` |

## Shortcuts

### kitty

On Linux, `cmd` is the Super key.

| Key                             | Action                    |
| ------------------------------- | ------------------------- |
| `ctrl+shift+enter`              | New window                |
| `ctrl+shift+h`                  | Split horizontal          |
| `ctrl+shift+v`                  | Split vertical            |
| `cmd+w`                         | Close window              |
| `ctrl+shift+]` / `ctrl+shift+[` | Next / previous window    |
| `ctrl+cmd+←↑↓→`                 | Focus neighbouring window |
| `ctrl+shift+l`                  | Next layout               |
| `ctrl+alt+r`                    | Tall layout               |
| `ctrl+alt+s`                    | Stack layout              |
| `ctrl+shift+t`                  | New tab                   |
| `ctrl+shift+←` / `→`            | Previous / next tab       |
| `ctrl+shift+q`                  | Close tab                 |
| `ctrl+shift+backspace`          | Reset font size           |

### Shell aliases

| Alias | Runs                             |
| ----- | -------------------------------- |
| `ls`  | `eza --icons --color=always`     |
| `ll`  | `eza -l --icons --color=always`  |
| `la`  | `eza -la --icons --color=always` |

## Install

Works on macOS and Linux (Debian/Ubuntu, Fedora, Arch).

### Automatic

```sh
cd terminal-setup
chmod +x install.sh
./install.sh
```

The script detects the OS, installs the packages, and backs up any existing `~/.zshrc`,
`~/.p10k.zsh` and kitty `.conf` files (as `*.bak.<timestamp>`) before overwriting them.

### Manual

1. Install kitty, zsh, git, curl and eza.

   macOS (installs [Homebrew](https://brew.sh) packages from the `Brewfile`, including the font):

   ```sh
   brew bundle --file=Brewfile
   ```

   Debian/Ubuntu:

   ```sh
   sudo apt install kitty zsh git curl unzip fontconfig eza
   ```

   Fedora:

   ```sh
   sudo dnf install kitty zsh git curl unzip fontconfig eza
   ```

   Arch:

   ```sh
   sudo pacman -S kitty zsh git curl unzip fontconfig eza
   ```

   If your distro has no `eza` package, see the [eza install guide](https://github.com/eza-community/eza/blob/main/INSTALL.md).

2. Install the font (Linux only, macOS gets it from the `Brewfile`):
   ```sh
   mkdir -p ~/.local/share/fonts/SauceCodeProNerdFont
   curl -fsSLO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/SourceCodePro.zip
   unzip SourceCodePro.zip -d ~/.local/share/fonts/SauceCodeProNerdFont
   fc-cache -f
   ```
3. Make zsh the default shell (Linux only, macOS already uses zsh):
   ```sh
   chsh -s "$(command -v zsh)"
   ```
4. Install Oh My Zsh:
   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
   ```
5. Install the theme and plugins:
   ```sh
   ZSH_CUSTOM=~/.oh-my-zsh/custom
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM/themes/powerlevel10k
   git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
   git clone https://github.com/zsh-users/zsh-syntax-highlighting $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
   ```
6. Copy the configs:
   ```sh
   cp configs/zshrc ~/.zshrc
   cp configs/p10k.zsh ~/.p10k.zsh
   mkdir -p ~/.config/kitty
   cp configs/kitty/*.conf ~/.config/kitty/
   ```
7. Restart kitty (on Linux, log out and back in if you changed the shell).

## Notes

- To redo the prompt style, run `p10k configure`.
- To change the colours, swap the `include` line in `configs/kitty/kitty.conf` for another
  theme, or pick one with `kitten themes`.
