---
description: Search online for interview topic information
allowed-tools: WebFetch, WebSearch, Read, Write, Glob, Grep
---

# Search Topic Command

Search online for information about an interview topic, list available topics, or run question-driven research on a folder of materials.

## Configuration

**Read settings from**: `config/research-config.yaml`

Settings include:
- `research.output_dir` - Where to save research output
- `research.question_generation` - Question types and count per document
- `research.web_research` - Web search settings and preferred sources
- `aliases` - Shortcuts like `@recsys` → `system-design/recommendation-system`

## Usage

```
/search-topic <topic>                          # Web search single topic (original)
/search-topic list                             # List available topics in knowledge/
/search-topic research <folder> [options]      # Process folder with question-driven research
/search-topic research @recsys                 # Use alias
/search-topic research @recsys --questions-only    # Generate questions, don't research yet
/search-topic research @recsys --resume            # Resume interrupted research
```

Examples:
- `/search-topic CAP theorem` - Web search for CAP theorem info
- `/search-topic list` - Show all topics with document counts
- `/search-topic research system-design/recommendation-system` - Full research pipeline
- `/search-topic research @recsys --questions-only` - Generate questions only

---

## Workflow: Single Topic Search (Original Behavior)

When argument is NOT `list` or `research`:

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

### Search Sources by Category

**System Design:**
- Engineering blogs: engineering.fb.com, netflixtechblog.com, eng.uber.com
- DDIA summaries
- High Scalability blog
- System Design Primer

**Algorithms:**
- Official language docs for implementations
- LeetCode discuss (patterns)
- GeeksforGeeks (explanations)
- Algorithm visualization sites

**Behavioral:**
- Leadership principle explanations
- STAR method guides
- Interview coaching resources

### Single Topic Output Format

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

---

## Workflow: List Topics (`/search-topic list`)

When argument is `list`:

1. **Scan knowledge folder**: Glob `knowledge/**/*.md` to find all materials
2. **Build topic tree**: Group files by folder structure
3. **Count materials**: Count `.md` files per topic (exclude README.md)
4. **Check research status**: Look for `research-output/<topic>/quiz-bank.yaml`
5. **Read config**: Load aliases from `config/research-config.yaml`
6. **Display formatted list**

### List Output Format

```markdown
## Available Topics for Research

| Topic | Documents | Research Status |
|-------|-----------|-----------------|
| system-design/recommendation-system | 41 files | Not researched |
| system-design/caching | 5 files | Complete (120 questions) |
| algorithms | 1 file | Not researched |
| behavioral | 1 file | Not researched |

### Quick Aliases
- `@recsys` → system-design/recommendation-system
- `@llm` → ml/llm-from-scratch

### Usage
```
/search-topic <topic>              # Web search single topic
/search-topic research <folder>    # Start research on folder
/search-topic research @alias      # Use alias
```
```

---

## Workflow: Research Folder (`/search-topic research <folder>`)

**Core Idea**: Questions drive the research. Questions generated from documents become quiz questions.

### Research Output Structure

```
research-output/
├── <topic>/
│   │
│   │  ═══════════════════════════════════════
│   │  INTERMEDIATE RESULTS (Resources + Plan)
│   │  ═══════════════════════════════════════
│   │
│   ├── topics.yaml               # Document index
│   ├── research-plan.yaml        # Questions to research + status
│   ├── resources/                # Raw resources gathered
│   │   ├── web/                  # Web search results (cached)
│   │   │   ├── amazon-itemcf.md
│   │   │   └── index.yaml        # URL → file mapping with fetch date
│   │   └── source-extracts/      # Excerpts from user's documents
│   │       └── <doc>-extracts.yaml
│   │
│   │  ═══════════════════════════════════════
│   │  FINAL RESULTS (Consolidated Knowledge)
│   │  ═══════════════════════════════════════
│   │
│   ├── knowledge.md              # Consolidated knowledge document
│   └── quiz-bank.yaml            # Quiz Q&A with full source tracking
```

### Phase 1: Discovery

1. **Read config**: Load `config/research-config.yaml`
2. **Resolve alias**: If topic starts with `@`, expand using config aliases
3. **Scan folder**: Glob `knowledge/<folder>/**/*.md`
4. **Count and validate**: Ensure files exist
5. **Create output directory**: `research-output/<folder>/`
6. **Generate topics.yaml**: Document index

**topics.yaml format:**
```yaml
topic: recommendation-system
path: knowledge/system-design/recommendation-system
scanned: "2026-01-25T10:00:00Z"
documents:
  - file: itemcf-notes.md
    size_bytes: 4523
    sections: ["Overview", "Algorithm", "Trade-offs"]
  - file: swing-model.md
    size_bytes: 3201
    sections: ["Introduction", "Math"]
total_documents: 41
```

### Phase 2: Question Generation

For each document:

1. **Read document content**
2. **Extract key concepts** (headers, bold text, key terms)
3. **Generate questions** using types from config:
   - Understanding: "What is {concept} and how does it work?"
   - Mechanism: "How does {concept} work step by step?"
   - Trade-offs: "What are the pros/cons of {concept}?"
   - Comparison: "How does {concept} compare to alternatives?"
   - Application: "When should you use {concept}?"
   - Real-world: "How do companies use {concept}?"
   - Edge cases: "What are the limitations of {concept}?"

4. **Save to research-plan.yaml**

**research-plan.yaml format:**
```yaml
topic: recommendation-system
created: "2026-01-25T10:00:00Z"
status: in_progress  # pending | in_progress | complete

documents:
  - file: itemcf-notes.md
    questions:
      - id: q-001
        question: "What is ItemCF and how does it calculate item similarity?"
        type: understanding
        status: pending  # pending | answered
        answer_source: null  # source_document | web_research

      - id: q-002
        question: "How do companies like Amazon apply ItemCF at scale?"
        type: real_world
        status: pending
        answer_source: null

stats:
  total_questions: 205
  answered: 0
  from_source: 0
  from_web: 0
```

### Phase 3: Research (Answer Questions)

For each question in research-plan.yaml:

1. **Check source document first** (source_first: true):
   - Search document for relevant content
   - Extract excerpt if found
   - Save to `resources/source-extracts/<doc>-extracts.yaml`

2. **If not in source, search web**:
   - Use WebSearch with question as query
   - Prefer sources from `preferred_sources` list
   - Fetch content with WebFetch
   - Save to `resources/web/<slug>.md`
   - Update `resources/web/index.yaml`

3. **Update research-plan.yaml**:
   - Set status to `answered`
   - Set answer_source appropriately

4. **Show progress**:
   ```
   Progress: [=====>                    ] 25/205 questions answered
   Q25: "How does ItemCF handle cold-start?"
        Source: Found in document (Section 3)
   ```

**resources/source-extracts/<doc>-extracts.yaml format:**
```yaml
document: itemcf-notes.md
extracted: "2026-01-25T10:05:00Z"

extracts:
  - id: ext-001
    section: "Algorithm"
    content: "ItemCF calculates similarity using cosine similarity..."
    keywords: ["ItemCF", "cosine similarity"]
    used_for_questions: ["q-001"]
```

**resources/web/index.yaml format:**
```yaml
resources:
  - id: web-001
    url: "https://aws.amazon.com/blogs/..."
    title: "Item-to-Item Collaborative Filtering at Amazon"
    fetched: "2026-01-25T10:15:00Z"
    local_file: "amazon-itemcf.md"
    used_for_questions: ["q-002"]
```

### Phase 4: Quiz Bank Creation

After all questions answered:

1. **Generate knowledge.md**: Consolidated knowledge with citations
2. **Generate quiz-bank.yaml**: Questions + answers with source tracking

**knowledge.md format:**
```markdown
# Recommendation System: ItemCF

## Overview

ItemCF (Item Collaborative Filtering) recommends items based on item-item
similarity derived from user behavior patterns.

> **Source**: itemcf-notes.md, Section 1
> "ItemCF的核心思想是从用户的行为中挖掘出物品之间的相似性"

## Real-World Applications

### Amazon's Implementation

Amazon uses item-to-item CF with pre-computed similarity tables.

> **Source**: [Amazon AWS Blog](https://aws.amazon.com/blogs/...)
> Fetched: 2026-01-25
```

**quiz-bank.yaml format:**
```yaml
topic: recommendation-system
generated: "2026-01-25T10:30:00Z"
total_questions: 205
stats:
  from_source_documents: 150
  from_web_research: 55

questions:
  - id: q-001
    question: "What is ItemCF and how does it calculate item similarity?"
    difficulty: easy
    answer: |
      ItemCF (Item Collaborative Filtering) recommends items based on
      item-item similarity derived from user behavior. Similarity is
      calculated using cosine similarity of user interaction vectors.

    # ═══ MANDATORY SOURCE TRACKING ═══
    source_type: source_document
    source_references:
      - type: user_document
        file: "itemcf-notes.md"
        section: "Algorithm"
        excerpt: "ItemCF calculates similarity using cosine similarity..."

  - id: q-002
    question: "How does Amazon apply ItemCF at scale?"
    difficulty: medium
    answer: |
      Amazon uses item-to-item collaborative filtering with:
      - Pre-computed item similarity tables
      - Incremental updates as user behavior changes

    source_type: web_research
    source_references:
      - type: web_resource
        url: "https://aws.amazon.com/blogs/..."
        title: "Item-to-Item Collaborative Filtering at Amazon"
        fetched: "2026-01-25T10:15:00Z"
        local_cache: "resources/web/amazon-itemcf.md"
```

---

## Research Command Options

### `--questions-only`

Generate questions but don't start research phase:

```
/search-topic research @recsys --questions-only
```

Output:
```markdown
## Questions Generated

Topic: system-design/recommendation-system
Documents scanned: 41
Questions generated: 205

Saved to: research-output/system-design/recommendation-system/research-plan.yaml

Next step: `/search-topic research @recsys` to answer questions
```

### `--resume`

Resume interrupted research from last checkpoint:

```
/search-topic research @recsys --resume
```

Reads `research-plan.yaml` and continues from first unanswered question.

---

## Source Tracking Rules

**CRITICAL**: Every answer MUST have traceable sources.

### Source Types

| Type | Description | Required Fields |
|------|-------------|-----------------|
| `source_document` | From user's knowledge files | `file`, `section`, `excerpt` |
| `web_research` | From web search | `url`, `title`, `fetched`, `local_cache` |
| `multiple` | Combined from multiple sources | Array of references |

### Validation Rules

1. **No orphan answers**: Every `answer` requires `source_references`
2. **Web sources cached**: All web content saved to `resources/web/`
3. **Excerpts required**: Include actual text that supports the answer
4. **Timestamps**: All web fetches include `fetched` date

---

## Instructions

### If argument is empty or help:
Show usage help with examples.

### If argument is `list`:
1. Glob `knowledge/**/*.md` to find all materials
2. Group by folder structure
3. Check `research-output/*/quiz-bank.yaml` for research status
4. Load aliases from config
5. Display formatted list

### If argument starts with `research`:
1. Parse remaining args for folder and options
2. Check for `--questions-only` or `--resume` flags
3. Load `config/research-config.yaml`
4. Resolve alias if topic starts with `@`
5. Validate folder exists and has `.md` files
6. Create output directory structure
7. **If --questions-only**:
   - Run Phase 1 (Discovery) and Phase 2 (Question Generation)
   - Stop and show summary
8. **If --resume**:
   - Load existing `research-plan.yaml`
   - Skip to first unanswered question
   - Continue Phase 3
9. **Otherwise (full research)**:
   - Run all phases: Discovery → Question Generation → Research → Quiz Creation
   - Show progress during research phase
   - Save all intermediate and final results
10. Display summary when complete

### Otherwise (single topic search):
1. Take the topic from `$ARGUMENTS`
2. Use WebSearch to find authoritative sources
3. Use WebFetch to get detailed information from top results
4. Synthesize into the single topic output format
5. Present to user
6. Ask if they want to save to `knowledge/` folder
