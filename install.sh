#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

backup() {
  if [[ -e "$1" ]]; then
    cp "$1" "$1.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backed up $1"
  fi
}

install_macos() {
  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
  fi
  brew bundle --file="$DIR/Brewfile"
}

install_linux_font() {
  local fonts="$HOME/.local/share/fonts/SauceCodeProNerdFont"
  if [[ -d "$fonts" ]]; then
    return
  fi
  echo "Installing SauceCodePro Nerd Font..."
  local tmp
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/SourceCodePro.zip" \
    https://github.com/ryanoasis/nerd-fonts/releases/latest/download/SourceCodePro.zip
  mkdir -p "$fonts"
  unzip -oq "$tmp/SourceCodePro.zip" -d "$fonts"
  rm -rf "$tmp"
  fc-cache -f "$fonts"
}

install_linux() {
  local pkgs=(zsh git curl unzip fontconfig kitty)
  if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y "${pkgs[@]}"
    sudo apt-get install -y eza || echo "eza not in apt repos, see https://github.com/eza-community/eza/blob/main/INSTALL.md"
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y "${pkgs[@]}"
    sudo dnf install -y eza || echo "eza not in dnf repos, see https://github.com/eza-community/eza/blob/main/INSTALL.md"
  elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Sy --needed --noconfirm "${pkgs[@]}" eza
  else
    echo "Unsupported package manager. Install manually: ${pkgs[*]} eza" >&2
    exit 1
  fi

  install_linux_font

  if [[ "$(basename "${SHELL:-}")" != "zsh" ]]; then
    chsh -s "$(command -v zsh)" || echo "Could not change shell, run: chsh -s $(command -v zsh)"
  fi
}

case "$(uname -s)" in
  Darwin) install_macos ;;
  Linux) install_linux ;;
  *) echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

clone() {
  [[ -d "$2" ]] || git clone --depth=1 "$1" "$2"
}
clone https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
clone https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

backup "$HOME/.zshrc"
cp "$DIR/configs/zshrc" "$HOME/.zshrc"

backup "$HOME/.p10k.zsh"
cp "$DIR/configs/p10k.zsh" "$HOME/.p10k.zsh"

mkdir -p "$HOME/.config/kitty"
for f in "$DIR"/configs/kitty/*.conf; do
  backup "$HOME/.config/kitty/$(basename "$f")"
  cp "$f" "$HOME/.config/kitty/"
done

echo "Done. Restart kitty (log out and back in on Linux if your shell was changed)."
