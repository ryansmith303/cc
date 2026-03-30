#!/bin/bash
# cc - Claude Code wrapper that auto-launches inside tmux
# Fixes the scroll-hijacking problem by leveraging tmux's copy-mode
#
# Usage: cc [any claude args...]
# Scrolling: just scroll up with mouse/trackpad — tmux enters copy-mode
#            automatically. Press 'q' or scroll back to bottom to exit.

SESSION="claude"

# If already inside tmux, just run claude directly
if [ -n "$TMUX" ]; then
    exec claude "$@"
fi

# Build the claude command with args
if [ $# -eq 0 ]; then
    CLAUDE_CMD="claude"
else
    # Properly quote arguments
    CLAUDE_CMD="claude"
    for arg in "$@"; do
        CLAUDE_CMD="$CLAUDE_CMD $(printf '%q' "$arg")"
    done
fi

# Kill any existing dead session
tmux kill-session -t "$SESSION" 2>/dev/null

# Create new session with claude, fall back to shell when claude exits
exec tmux new-session -s "$SESSION" "$CLAUDE_CMD; exec $SHELL"
