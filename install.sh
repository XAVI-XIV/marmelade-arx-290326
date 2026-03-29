#!/bin/bash

echo "Installing Marmelade..."

REPO_DIR="$(pwd)"

# --- Ensure ~/bin exists ---
mkdir -p "$HOME/bin"

# --- Make script executable ---
chmod +x "$REPO_DIR/bin/marmelade"

# --- Symlink to ~/bin ---
ln -sf "$REPO_DIR/bin/marmelade" "$HOME/bin/marmelade"

# --- Add ~/bin to PATH if missing ---
if ! echo "$PATH" | grep -q "$HOME/bin"; then
    echo 'export PATH="$HOME/bin:$PATH"' >> "$HOME/.bashrc"
    echo "Added ~/bin to PATH"
    echo "Run: source ~/.bashrc  (or restart terminal)"
fi

# --- Create user config if missing ---
mkdir -p "$HOME/.config/marmelade"
if [[ ! -f "$HOME/.config/marmelade/config.conf" ]]; then
    cp "$REPO_DIR/config/default.conf" "$HOME/.config/marmelade/config.conf"
    echo "Created user config at ~/.config/marmelade/config.conf"
fi

echo "Installation complete!"
echo "Run: marmelade -l   to list shortcuts"
echo "Run: marmelade -o yt   to open YouTube"