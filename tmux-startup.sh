#!/bin/bash

TMUX=/opt/homebrew/bin/tmux

# Start or attach to tmux session
tmux new-session -A -s main -d

# Split window horizontally (side by side)
tmux split-window -h -t main

# Select left pane and start nvim
tmux select-pane -t main:0.0
tmux send-keys -t main:0.0 'nvim' C-m

# Select right pane (terminal)
tmux select-pane -t main:0.1

# Attach to the session
tmux attach -t main
