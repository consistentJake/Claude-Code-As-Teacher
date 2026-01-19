#!/bin/bash
# Auto-Log Hook - Triggered after each Claude response to log key points

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
TODAY=$(date +%Y-%m-%d)
SESSION_DIR="$PROJECT_DIR/sessions/$TODAY"
LOG_FILE="$SESSION_DIR/auto-log.txt"

# Ensure session directory exists
mkdir -p "$SESSION_DIR"

# Append timestamp to auto-log
echo "---" >> "$LOG_FILE"
echo "Timestamp: $(date +%H:%M:%S)" >> "$LOG_FILE"

# The actual content logging will be handled by the note-taker subagent
# This hook just marks that a response occurred for later processing

echo "RESPONSE_LOGGED: $(date +%H:%M:%S)"
