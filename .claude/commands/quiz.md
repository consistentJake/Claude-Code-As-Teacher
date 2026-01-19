---
description: Quiz user based on their knowledge base materials
allowed-tools: Read, Grep, Glob, Write
---

# Quiz Command

Quiz the user based on their own knowledge base materials.

## Usage

```
/quiz <topic-path>
```

Examples:
- `/quiz system-design/caching`
- `/quiz algorithms/dynamic-programming`
- `/quiz behavioral`
- `/quiz projects/project-1`

## Workflow

1. **Parse the topic** from the argument
2. **Find relevant files** in `knowledge/` folder
3. **Read the user's materials** to understand what they've documented
4. **Generate questions** based on THEIR notes (not generic questions)
5. **Ask questions interactively** using Socratic method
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

### Socratic Flow
1. Ask the question
2. Wait for their answer
3. Compare to their source material
4. If correct: Acknowledge and ask a follow-up
5. If incorrect: Guide them back to their notes, don't just give the answer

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

**Question 1**: [Question based on their materials]
```

### After Each Answer

```markdown
**Feedback**: [Correct/Partially correct/Let's revisit this]

[If correct]: Great! Your notes mention that [related point].
[If incorrect]: Your notes in [file] say [correct info]. Let me help you understand...

**Question 2**: [Next question or follow-up]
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
2. Map to knowledge folder:
   - `system-design/*` → `knowledge/system-design/`
   - `algorithms/*` → `knowledge/algorithms/`
   - `behavioral` → `knowledge/behavioral/`
   - `projects/*` → `knowledge/projects/`
3. Use Glob to find matching files
4. Read all relevant files before starting

## Instructions

1. Parse topic from arguments
2. Glob for files: `knowledge/{topic}/**/*.md`
3. Read all matching files
4. Generate 3-5 questions from the content
5. Ask questions one at a time
6. Wait for answers (don't answer for them)
7. Provide feedback referencing their notes
8. Summarize performance at the end
9. Offer to note gaps in session log
