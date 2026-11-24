#!/bin/zsh

# Create config directory if it doesn't exist
mkdir -p "$HOME/.config"

# Copy starship.toml from dotfiles to .config
if [[ -f "$HOME/.dotfiles/runs/starship.toml" ]]; then
    cp "$HOME/.dotfiles/runs/starship.toml" "$HOME/.config/starship.toml"
    echo "Starship config copied successfully."
fi

# Create ghostty config directory
mkdir -p "$HOME/.config/ghostty"

# Copy ghostty config
if [[ -f "$HOME/.dotfiles/runs/ghostty-config" ]]; then
    # XDG standard path (recommended for consistency)
    cp "$HOME/.dotfiles/runs/ghostty-config" "$HOME/.config/ghostty/config"

    echo "Ghostty config copied successfully."

fi

# Copy custom ghostty theme
if [[ -f "$HOME/.dotfiles/runs/ghostty-theme" ]]; then
    mkdir -p "$HOME/.config/ghostty/themes"
    cp "$HOME/.dotfiles/runs/ghostty-theme" "$HOME/.config/ghostty/themes/Zed One Dark"
    echo "Ghostty theme copied successfully."
fi
