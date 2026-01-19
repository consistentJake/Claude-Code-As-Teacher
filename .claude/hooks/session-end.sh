#!/bin/bash
# Session End Hook - Finalizes session notes and prompts progress update

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
TODAY=$(date +%Y-%m-%d)
SESSION_DIR="$PROJECT_DIR/sessions/$TODAY"
SESSION_FILE="$SESSION_DIR/session-notes.md"

# Add end time to session notes if file exists
if [ -f "$SESSION_FILE" ]; then
    # Append session end info
    echo "" >> "$SESSION_FILE"
    echo "---" >> "$SESSION_FILE"
    echo "**Session End Time**: $(date +%H:%M)" >> "$SESSION_FILE"
fi

# Clean up auto-log if it exists (it's been processed)
AUTO_LOG="$SESSION_DIR/auto-log.txt"
if [ -f "$AUTO_LOG" ]; then
    # Count entries for summary
    RESPONSE_COUNT=$(grep -c "Timestamp:" "$AUTO_LOG" 2>/dev/null || echo "0")
    echo "Session had $RESPONSE_COUNT logged responses"
fi

echo "SESSION_ENDED: $TODAY"
echo "Remember to run /review-progress to update the tracker!"
