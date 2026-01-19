---
description: Search online for interview topic information
allowed-tools: WebFetch, WebSearch, Read, Write
---

# Search Topic Command

Search online for information about an interview topic and save key findings.

## Usage

```
/search-topic <topic>
```

Examples:
- `/search-topic CAP theorem`
- `/search-topic two pointers pattern`
- `/search-topic system design rate limiting`

## Workflow

1. **Parse the topic** from the argument
2. **Search authoritative sources**:
   - Official documentation
   - Engineering blogs (Netflix, Uber, Meta engineering blogs)
   - Well-known resources (DDIA, High Scalability, etc.)
   - Interview prep sites for patterns
3. **Synthesize key information**:
   - Core concepts
   - Common interview angles
   - Trade-offs to know
   - Common follow-up questions
4. **Present findings** to the user
5. **Optionally save** to knowledge base if user confirms

## Search Sources by Category

### System Design
- Engineering blogs: engineering.fb.com, netflixtechblog.com, eng.uber.com
- DDIA summaries
- High Scalability blog
- System Design Primer

### Algorithms
- Official language docs for implementations
- LeetCode discuss (patterns)
- GeeksforGeeks (explanations)
- Algorithm visualization sites

### Behavioral
- Leadership principle explanations
- STAR method guides
- Interview coaching resources

## Output Format

```markdown
## [Topic Name]

### Core Concepts
[2-3 key points to understand]

### Interview Context
- Why interviewers ask about this
- Common variations of the question
- Typical follow-up questions

### Key Points to Remember
- [Bullet point 1]
- [Bullet point 2]
- [Bullet point 3]

### Trade-offs to Know
- [Trade-off 1]
- [Trade-off 2]

### Sources
- [Link 1]
- [Link 2]
```

## Instructions

1. Take the topic from `$ARGUMENTS`
2. Use WebSearch to find authoritative sources
3. Use WebFetch to get detailed information from top results
4. Synthesize into the format above
5. Present to user
6. Ask if they want to save to `knowledge/` folder
