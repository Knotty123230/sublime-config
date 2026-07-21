#!/bin/bash

# Sublime Text macOS config install script
# This script installs all Sublime Text configs and symlinks .neovintageousrc

SUBLIME_USER_DIR="$HOME/Library/Application Support/Sublime Text/Packages/User"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Sublime Text configuration..."

# Ensure Sublime User directory exists
mkdir -p "$SUBLIME_USER_DIR"

# Copy all settings files
echo "Copying settings files..."
cp "$REPO_DIR"/User/*.sublime-settings "$SUBLIME_USER_DIR/"
cp "$REPO_DIR"/User/*.sublime-keymap "$SUBLIME_USER_DIR/"

# Copy .neovintageousrc
echo "Copying .neovintageousrc..."
cp "$REPO_DIR/User/.neovintageousrc" "$SUBLIME_USER_DIR/"

# Create symlink for .neovintageousrc in home directory
echo "Creating symlink for .neovintageousrc in ~/"
ln -sf "$SUBLIME_USER_DIR/.neovintageousrc" ~/.neovintageousrc

echo "Done! Restart Sublime Text to apply the changes."
