#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# dotfiles setup — mallytj/dotfiles
# Works on: macOS (Homebrew) and Ubuntu (apt / GitHub Codespaces)
# ============================================================

DOTFILES="$HOME/dotfiles"
CONFIG="$HOME/.config"

# ---------- helpers ----------
symlink() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$1"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        echo "  [skip] $dst exists"
    else
        mkdir -p "$(dirname "$dst")"
        ln -s "$src" "$dst"
        echo "  [link] $dst → $src"
    fi
}

is_macos() { [[ "$(uname -s)" == "Darwin" ]]; }
has() { command -v "$1" &>/dev/null; }

# ---------- 1. symlink everything ----------
echo "==> Linking dotfiles..."

# top-level dotfiles
symlink ".gitconfig"
symlink ".tmux.conf"
symlink ".zprofile"
symlink ".zshenv"

# .config subdirs — link each individually to avoid overwriting whole .config
for dir in "$DOTFILES/.config"/*/; do
    name="$(basename "$dir")"
    target="$CONFIG/$name"
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "  [skip] $target exists"
    else
        ln -s "$dir" "$target"
        echo "  [link] $target → $dir"
    fi
done

# ---------- 2. fix OS-specific paths ----------
echo "==> Patching OS-specific paths..."

# fzf.zsh — replace macOS Homebrew path with auto-detect
FZF_ZS="$DOTFILES/.config/zsh/fzf.zsh"
if is_macos; then
    FZF_BASE="/opt/homebrew/opt/fzf/shell"
else
    # Ubuntu/Codespaces: fzf installs to /usr/share or via git
    if [ -d "/usr/share/doc/fzf/examples" ]; then
        FZF_BASE="/usr/share/doc/fzf/examples"
    elif [ -f "/usr/share/fzf/key-bindings.zsh" ]; then
        FZF_BASE="/usr/share/fzf"
    else
        FZF_BASE="/usr/share/doc/fzf/examples"
    fi
fi
sed -i '' "s|source /opt/homebrew/opt/fzf/shell/|source $FZF_BASE/|" "$FZF_ZS" 2>/dev/null || \
    sed -i "s|source /opt/homebrew/opt/fzf/shell/|source $FZF_BASE/|" "$FZF_ZS"

# .zshrc — comment out macOS-only PATH entries on Linux
if ! is_macos; then
    ZSHRC="$DOTFILES/.config/zsh/.zshrc"
    sed -i '' 's|^export PATH="/Users/mally/.antigravity|# [linux-skip] &|' "$ZSHRC" 2>/dev/null || \
        sed -i 's|^export PATH="/Users/mally/.antigravity|# [linux-skip] &|' "$ZSHRC"
    # Also comment lean-ctx binary path if it doesn't exist
    if ! has lean-ctx; then
        sed -i '' 's|^/opt/homebrew/bin/lean-ctx|# [lean-ctx missing] /opt/homebrew/bin/lean-ctx|' "$DOTFILES/.config/zsh/plugins.zsh" 2>/dev/null || \
            sed -i 's|^/opt/homebrew/bin/lean-ctx|# [lean-ctx missing] /opt/homebrew/bin/lean-ctx|' "$DOTFILES/.config/zsh/plugins.zsh"
    fi
fi

# ---------- 3. install packages ----------
echo "==> Installing packages..."

if is_macos; then
    # Homebrew
    has brew || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    brew install \
        starship zoxide fzf fd bat eza ripgrep \
        neovim tmux yazi lazygit gh \
        ncspot || true

    # fzf keybindings (Homebrew post-install)
    "$(brew --prefix)/opt/fzf/install" --all --no-bash --no-fish 2>/dev/null || true

else
    # Ubuntu / Codespaces
    sudo apt-get update -qq

    # base packages
    sudo apt-get install -y -qq \
        zsh tmux fd-find ripgrep bat fzf \
        xclip wl-clipboard || true

    # starship
    if ! has starship; then
        curl -sS https://starship.rs/install.sh | sh -s -- -y
    fi

    # zoxide
    if ! has zoxide; then
        curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash
    fi

    # eza
    if ! has eza; then
        sudo apt-get install -y -qq eza 2>/dev/null || {
            # fallback: install from github
            EZA_VER="0.20.21"
            curl -sSL "https://github.com/eza-community/eza/releases/download/v${EZA_VER}/eza_x86_64-unknown-linux-gnu.tar.gz" | \
                sudo tar xz -C /usr/local/bin
        }
    fi

    # neovim (need >=0.9 for LazyVim)
    if ! has nvim; then
        sudo add-apt-repository -y ppa:neovim-ppa/unstable 2>/dev/null || true
        sudo apt-get install -y -qq neovim 2>/dev/null || {
            # fallback: appimage
            curl -sSL -o /tmp/nvim.appimage https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
            chmod +x /tmp/nvim.appimage
            sudo mv /tmp/nvim.appimage /usr/local/bin/nvim
        }
    fi

    # yazi
    if ! has yazi; then
        # yazi provides a binary, install via cargo or their script
        curl -sS https://yazi-rs.github.io/install.sh | bash 2>/dev/null || {
            # fallback: cargo
            has cargo && cargo install --locked yazi-fm yazi-cli || echo "  [warn] yazi install failed (install rust/cargo first)"
        }
    fi

    # lazygit
    if ! has lazygit; then
        LAZYGIT_VER=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
        curl -sSL "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VER}_Linux_x86_64.tar.gz" | \
            sudo tar xz -C /usr/local/bin lazygit
    fi

    # gh (already on Codespaces, but ensure)
    has gh || sudo apt-get install -y -qq gh 2>/dev/null || true

    # ncspot (optional)
    has ncspot || echo "  [skip] ncspot — install manually if needed"

    # fd → fd-find symlink (Ubuntu names it fdfind)
    if has fdfind && ! has fd; then
        sudo ln -sf "$(which fdfind)" /usr/local/bin/fd 2>/dev/null || true
    fi

    # bat → batcat symlink (Ubuntu names it batcat)
    if has batcat && ! has bat; then
        sudo ln -sf "$(which batcat)" /usr/local/bin/bat 2>/dev/null || true
    fi
fi

# ---------- 4. nvim: bootstrap LazyVim ----------
echo "==> Bootstrapping LazyVim..."
if has nvim; then
    LAZYVIM_DIR="$CONFIG/nvim"
    # LazyVim bootstraps itself on first nvim launch via config/lazy.lua
    echo "  LazyVim will auto-bootstrap on first 'nvim' run."
else
    echo "  [skip] nvim not installed"
fi

# ---------- 5. set zsh as default shell ----------
echo "==> Setting zsh as default shell..."
if [ "$SHELL" != "$(which zsh)" ] && has zsh; then
    if is_macos; then
        sudo dscl . -create "/Users/$USER" UserShell "$(which zsh)" 2>/dev/null || \
            echo "  [warn] could not set shell — add '$(which zsh)' to /etc/shells and chsh"
    else
        chsh -s "$(which zsh)" || echo "  [warn] could not chsh"
    fi
fi

# ---------- done ----------
echo ""
echo "══════════════════════════════════════════════"
echo "  dotfiles installed!"
echo "  Restart your shell (exec zsh) or open a new"
echo "  terminal to see changes."
echo "══════════════════════════════════════════════"
