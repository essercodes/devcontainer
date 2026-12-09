#!/usr/bin/env bash

set -euo pipefail

BIN_DIR="/usr/local/sbin"

cp "$CONTAINER_WORKSPACE_FOLDER/.devcontainer/bin/set_shortcuts.sh" "$BIN_DIR"
cp "$CONTAINER_WORKSPACE_FOLDER/.devcontainer/bin/as_non_admin.sh" "$BIN_DIR"
cp "$CONTAINER_WORKSPACE_FOLDER/.devcontainer/bin/op_env_run.sh" "$BIN_DIR"
cp "$CONTAINER_WORKSPACE_FOLDER/.devcontainer/bin/claude_ide.sh" "$BIN_DIR"

LINE="source $BIN_DIR/set_shortcuts.sh"
BASHRC="/home/$REMOTE_USER/.bashrc"
grep -qxF "$LINE" "$BASHRC" 2>/dev/null || echo "$LINE" >> "$BASHRC"

chown root:root "$BIN_DIR/set_shortcuts.sh"
chown root:root "$BIN_DIR/as_non_admin.sh"
chown root:root "$BIN_DIR/shortcut_as_non_admin.sh"
chown root:root "$BIN_DIR/claude_ide.sh"
chmod 0555 "$BIN_DIR/set_shortcuts.sh"
chmod 0555 "$BIN_DIR/as_non_admin.sh"
chmod 0555 "$BIN_DIR/shortcut_as_non_admin.sh"
chmod 0555 "$BIN_DIR/claude_ide.sh"

global_git_ignore_url=${GLOBAL_GIT_IGNORE_URL:-"https://raw.githubusercontent.com/essercodes/dotfiles/refs/heads/main/global-gitignore"}
global_git_ignore_path="/home/$REMOTE_USER/.global-gitignore" 
sudo -u "$REMOTE_USER" -- curl -s -o "$global_git_ignore_path" "$global_git_ignore_url"
sudo -u "$REMOTE_USER" -- git config --global core.excludesfile "$global_git_ignore_path"

sudo -u "$REMOTE_USER" -- git config --global --add safe.directory "$CONTAINER_WORKSPACE_FOLDER"
