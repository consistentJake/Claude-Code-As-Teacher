---
description: Quiz user based on their knowledge base materials
allowed-tools: Read, Grep, Glob, Write
---

# Quiz Command

Quiz the user based on their own knowledge base materials.

## Configuration

**Read settings from**: `config/quiz-config.yaml`

Settings include:
- `quiz.questions.default` - Number of questions (default: 5)
- `quiz.question_types` - Which question types to enable
- `quiz.difficulty` - Distribution of easy/medium/hard
- `quiz.feedback_level` - minimal, normal, or detailed
- `aliases` - Shortcuts like `@recsys` → `system-design/recommendation-system`

## Usage

```
/quiz                              # Show help and available topics
/quiz list                         # List all topics with file counts
/quiz <topic-path> [num-questions] # Start a quiz
```

Examples:
- `/quiz` - Show available topics
- `/quiz list` - List all topics and subtopics with material counts
- `/quiz system-design` - Quiz on ALL system design materials
- `/quiz system-design/caching` - Quiz on caching only
- `/quiz system-design/caching 10` - 10 questions on caching
- `/quiz @recsys` - Use alias for recommendation-system
- `/quiz @llm 7` - 7 questions on LLM materials
- `/quiz ml/llm-from-scratch`

## Workflow

1. **Parse the topic** from the argument
2. **Find relevant files** in `knowledge/` folder
3. **Read the user's materials** to understand what they've documented
4. **Generate questions** based on THEIR notes (not generic questions)
5. **For each question**:
   - Prepare the relevant excerpt internally (2-4 paragraphs of context)
   - Show the question with source filename only (reference hidden)
   - Tell user they can type "hint" to see the reference
   - If user types "hint": show the excerpt, then restate the question
   - If user answers: evaluate and provide feedback
6. **Verify answers** against their source material
7. **Provide feedback** referencing their notes

## Question Generation Rules

### Based on User's Materials
- Questions should come from concepts in THEIR files
- Reference specific points they've written
- Test understanding of what they claim to know
- If they documented trade-offs, ask about those trade-offs

### Question Types
1. **Recall**: "According to your notes, what are the key properties of...?"
2. **Understanding**: "Can you explain why [concept from their notes] matters?"
3. **Application**: "How would you apply [pattern they documented] to this scenario?"
4. **Comparison**: "What's the difference between [X] and [Y] from your notes?"
5. **Edge Cases**: "What happens when [edge case related to their documented concept]?"

### Socratic Flow (Interactive Study-Then-Answer)
1. **Show question with source file**: Display the question and mention which file it comes from
2. **Offer hint option**: Tell user they can type "hint" to see the reference material
3. **If user types "hint"**: Show the relevant excerpt (2-4 paragraphs), then restate the question
4. **If user answers directly**: Evaluate their answer
5. **Compare to their source material**
6. If correct: Acknowledge and move to next question
7. If incorrect: Show the relevant reference they missed, guide them to understand

## Answer Verification

When user answers:
1. Compare their response to what's in their knowledge base
2. Check for:
   - Key terms they should have mentioned
   - Trade-offs they documented
   - Specific details from their notes
3. Provide feedback:
   - "That matches what you wrote in [file]..."
   - "Your notes mention [X] which you didn't include..."
   - "Good, and your notes also point out that..."

## Output Format

### Starting a Quiz

```markdown
## Quiz: [Topic]

I've read your notes on [topic] from `knowledge/[path]`.

Let me test your understanding...

---

### Question 1

📖 **Source**: `[filename].md`

**Question**: [Question based on the material]

💡 *Type "hint" or "show reference" to see the relevant excerpt from your notes before answering.*

---
```

### When User Types "hint" or "show reference"

Show the reference material:

```markdown
**Reference from your notes** (`[filename].md`):

> [Relevant excerpt from their notes - the specific passage that relates to this question. Include enough context (2-4 paragraphs) so they can understand the concept before answering.]

---

Now, based on this material: [Restate the question briefly]
```

### After Each Answer

```markdown
**Feedback**: [Correct/Partially correct/Let's revisit this]

[If correct]: Great! Your notes mention that [related point].
[If incorrect]: Your notes in [file] say [correct info]. Let me help you understand...

---

### Question 2

📖 **Source**: `[filename].md`

**Question**: [Next question]

💡 *Type "hint" to see the reference material.*

---
```

### Quiz Summary

```markdown
## Quiz Complete

**Results**: [X/Y] questions answered correctly

**Strong Areas**:
- [Topic they knew well]

**Review Needed**:
- [Topic to revisit]

**Recommendation**: [Suggested action]
```

## File Discovery

1. Parse topic from `$ARGUMENTS`
2. **Check for alias**: If topic starts with `@`, look up in `config/quiz-config.yaml` aliases
3. Map to knowledge folder:
   - `system-design/*` → `knowledge/system-design/`
   - `algorithms/*` → `knowledge/algorithms/`
   - `ml/*` → `knowledge/ml/`
   - `behavioral` → `knowledge/behavioral/`
   - `projects/*` → `knowledge/projects/`
4. Use Glob to find matching files
5. Read all relevant files before starting

## Instructions

### If no arguments OR argument is "list":

1. **Scan knowledge folder**: Glob `knowledge/**/*.md` to find all materials
2. **Build topic tree**: Group files by folder structure
3. **Count materials**: Count `.md` files per topic (exclude README.md from counts)
4. **Read config**: Load aliases from `config/quiz-config.yaml`
5. **Display formatted list**:

```markdown
## Available Quiz Topics

### Categories
| Topic | Subtopics | Materials | Alias |
|-------|-----------|-----------|-------|
| system-design | 2 | 5 files | - |
| └─ recommendation-system | - | 3 files | @recsys |
| └─ caching | - | 2 files | @cache |
| algorithms | 3 | 8 files | - |
| ml | 1 | 4 files | - |
| └─ llm-from-scratch | - | 4 files | @llm |
| behavioral | 0 | 2 files | - |
| books | 0 | 1 file | - |

### Quick Aliases
- `@recsys` → system-design/recommendation-system
- `@llm` → ml/llm-from-scratch

### Usage
`/quiz <topic>` or `/quiz <topic> <num-questions>`
```

6. **If a topic has 0 materials**: Show "(empty - add materials to quiz)"

### If topic argument provided:

1. **Read config**: Load `config/quiz-config.yaml` for settings
2. **Parse arguments**: Extract topic and optional question count from `$ARGUMENTS`
3. **Resolve alias**: If topic starts with `@`, expand using config aliases
4. **Glob for files**: `knowledge/{topic}/**/*.md` (exclude README.md)
5. **Check for materials**: If no `.md` files found (or only README), tell user:
   - "No materials found in `knowledge/{topic}/`. Add your notes or transcripts first."
   - Show what files would be expected
6. **Read all matching files**
7. **Generate questions**: Use count from args, or `quiz.questions.default` from config
8. **Apply difficulty distribution**: Follow `quiz.difficulty` percentages
9. **Ask questions one at a time** - wait for answers
10. **Provide feedback**: Reference their notes, verbosity per `quiz.feedback_level`
11. **Summarize performance** at the end
12. **Log gaps**: If `quiz.auto_log_gaps` is true, offer to note gaps in session log
