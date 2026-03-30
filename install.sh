#!/bin/bash
set -e

echo "Installing cc - Claude Code scroll fix wrapper"
echo ""

# Check for tmux
if ! command -v tmux &>/dev/null; then
    echo "tmux not found. Installing via Homebrew..."
    if ! command -v brew &>/dev/null; then
        echo "Error: Homebrew not found. Install it first: https://brew.sh"
        exit 1
    fi
    brew install tmux
fi

# Install cc binary
INSTALL_DIR="$HOME/.local/bin"
mkdir -p "$INSTALL_DIR"
cp cc "$INSTALL_DIR/cc"
chmod +x "$INSTALL_DIR/cc"

# Install tmux config (backup existing)
if [ -f "$HOME/.tmux.conf" ]; then
    echo "Backing up existing ~/.tmux.conf to ~/.tmux.conf.bak"
    cp "$HOME/.tmux.conf" "$HOME/.tmux.conf.bak"
fi
cp tmux.conf "$HOME/.tmux.conf"

# Check PATH
if ! echo "$PATH" | grep -q "$INSTALL_DIR"; then
    echo ""
    echo "⚠  ~/.local/bin is not in your PATH. Add it:"
    echo ""
    SHELL_NAME=$(basename "$SHELL")
    if [ "$SHELL_NAME" = "zsh" ]; then
        echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc"
    elif [ "$SHELL_NAME" = "bash" ]; then
        echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
    elif [ "$SHELL_NAME" = "fish" ]; then
        echo "  fish_add_path ~/.local/bin"
    fi
    echo ""
fi

echo ""
echo "Done! Run 'cc' instead of 'claude' to get scroll-safe sessions."
echo ""
echo "Quick reference:"
echo "  Scroll up     mouse/trackpad (enters copy-mode automatically)"
echo "  Exit scroll   q or scroll to bottom"
echo "  Detach        Ctrl-Space then d"
echo "  Reattach      tmux attach"
