

# CCTeacher

AI-powered senior software engineer interview preparation using guided learning.

## Quick Start

```bash
# Start a session
claude

# Switch to teaching mode
/teacher

# Switch to interview mode
/interviewer

# Quiz yourself on a topic
/quiz system-design/recommendation-system

# Search for a topic online
/search-topic CAP theorem

# Review your progress
/review-progress
```

---

## Available Tools

### Skills (Mode Switching)

| Command | Description |
|---------|-------------|
| `/teacher` | Teaching mode - Socratic method, explains concepts, verifies understanding |
| `/interviewer` | Interview mode - conducts mock interviews, challenges your answers |

### Commands

| Command | Description |
|---------|-------------|
| `/quiz` | Show available topics and aliases |
| `/quiz list` | List all topics with material counts |
| `/quiz <topic>` | Quiz based on YOUR materials in `knowledge/` folder |
| `/quiz <topic> <n>` | Quiz with specific number of questions |
| `/search-topic <topic>` | Search online for topic info, optionally save to knowledge base |
| `/review-progress` | Analyze learning progress, identify gaps, get recommendations |

---

## Usage Examples

### Teaching Mode

```
/teacher

> "Explain CAP theorem to me"

Claude will:
1. Ask what you already know
2. Build on your knowledge
3. Explain with examples (~200 words)
4. Check your understanding with follow-up questions
```

### Interview Mode

```
/interviewer

> "Give me a system design interview"

Claude will:
1. Present a system to design (e.g., "Design Twitter")
2. Ask clarifying questions
3. Challenge your decisions
4. Probe for trade-offs
5. Give feedback at the end
```

### Quiz Mode

```
# See what topics are available
/quiz list

# Output:
## Available Quiz Topics
| Topic                    | Materials | Alias   |
|--------------------------|-----------|---------|
| system-design            | 5 files   | -       |
| └─ recommendation-system | 3 files   | @recsys |
| ml                       | 4 files   | -       |
| └─ llm-from-scratch      | 4 files   | @llm    |
...

# Start a quiz
/quiz @recsys           # Use alias
/quiz @llm 10           # 10 questions on LLM

Claude will:
1. Read YOUR notes from that folder
2. Generate questions from YOUR materials
3. Ask questions (default 5, configurable)
4. Verify answers against your notes
5. Guide you back to notes if wrong (not just give answers)
```

### Topic Search

```
/search-topic consistent hashing

Claude will:
1. Search authoritative sources online
2. Synthesize key information
3. Present: Core concepts, interview context, trade-offs
4. Optionally save to your knowledge base
```

---

## Folder Structure

```
CCTeacher/
├── knowledge/                    # YOUR learning materials
│   ├── system-design/
│   │   ├── recommendation-system/   # Add recsys materials here
│   │   ├── caching/
│   │   ├── databases/
│   │   └── ...
│   ├── algorithms/
│   │   ├── dynamic-programming/
│   │   ├── graphs/
│   │   └── ...
│   ├── ml/
│   │   └── llm-from-scratch/        # Add LLM materials here
│   ├── behavioral/
│   ├── projects/                    # Project docs, architecture, decisions
│   └── books/                       # Reference books
├── config/
│   └── quiz-config.yaml             # Quiz settings
├── sessions/                        # Auto-generated session logs
│   └── YYYY-MM-DD/
├── progress/
│   └── interview-tracker.md         # Master progress tracker
└── .claude/
    ├── skills/                      # /teacher, /interviewer
    ├── commands/                    # /quiz, /search-topic, /review-progress
    └── agents/                      # Background note-taker
```

---

## Configuration

### Quiz Settings (`config/quiz-config.yaml`)

```yaml
quiz:
  questions:
    default: 5      # Questions per session
    min: 3
    max: 15

  question_types:
    recall: true
    understanding: true
    application: true
    comparison: true
    edge_cases: true

  difficulty:
    easy: 30
    medium: 50
    hard: 20

# Quick aliases
aliases:
  "@recsys": "system-design/recommendation-system"
  "@llm": "ml/llm-from-scratch"
```

---

## Adding Your Materials

### Video Transcripts

1. Get transcript (YouTube auto-captions, Otter.ai, etc.)
2. Save as `.md` file in appropriate topic folder
3. Clean up formatting if needed
4. Quiz yourself: `/quiz <topic-folder>`

### Notes

Create markdown files with:
- Key concepts
- Trade-offs
- Examples
- Your own understanding

### Example File Structure

```
knowledge/ml/llm-from-scratch/
├── transformer-architecture.md
├── attention-mechanism.md
├── karpathy-gpt-video.md
└── training-pipeline.md
```

---

## Session Tracking

Sessions are automatically logged to `sessions/YYYY-MM-DD/`:
- Topics covered
- Knowledge gaps identified
- Comprehension checks
- Practice problems

Master progress tracked in `progress/interview-tracker.md`.

---

## Tips

1. **Add materials before quizzing** - Quiz generates questions from YOUR notes
2. **Use teaching mode first** - Understand concepts before interview practice
3. **Review progress weekly** - Run `/review-progress` to identify gaps
4. **Organize by topic** - Use subfolders for better quiz targeting
5. **Include trade-offs** - Interview questions often focus on trade-offs
