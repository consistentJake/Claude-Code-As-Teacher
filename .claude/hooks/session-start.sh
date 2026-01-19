#!/bin/bash
# Session Start Hook - Creates today's session directory and loads previous context

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
TODAY=$(date +%Y-%m-%d)
SESSION_DIR="$PROJECT_DIR/sessions/$TODAY"

# Create today's session directory if it doesn't exist
mkdir -p "$SESSION_DIR"

# Create session notes file if it doesn't exist
SESSION_FILE="$SESSION_DIR/session-notes.md"
if [ ! -f "$SESSION_FILE" ]; then
    cat > "$SESSION_FILE" << EOF
# Session Notes - $TODAY

## Session Overview
- **Date**: $TODAY
- **Start Time**: $(date +%H:%M)
- **Topics Covered**: [To be filled]
- **Mode**: [Teacher/Interviewer]

---

## Topics Discussed

### Topic 1: [Name]
- **Initial Understanding**:
- **Concepts Explained**:
- **Comprehension Check Result**:
- **Follow-up Needed**:

---

## Knowledge Gaps Identified

| Topic | Severity | Notes |
|-------|----------|-------|
| - | - | - |

---

## Topics Mastered

| Topic | Confidence | Notes |
|-------|------------|-------|
| - | - | - |

---

## Practice Problems

| Problem | Type | Result | Notes |
|---------|------|--------|-------|
| - | - | - | - |

---

## Session Summary
- **Key Achievements**:
- **Areas for Review**:
- **Next Steps**:

EOF
fi

# Output context for Claude (sent via stdin to Claude if needed)
echo "SESSION_INITIALIZED: $SESSION_DIR"
echo "Today is $TODAY. Session directory ready at sessions/$TODAY/"
