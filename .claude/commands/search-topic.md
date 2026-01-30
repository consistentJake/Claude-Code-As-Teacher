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
/search-topic research @recsys                 # Use alias (creates new session)
/search-topic research @recsys --name "focus-itemcf"   # Named session
/search-topic research @recsys --questions-only    # Generate questions, don't research yet
/search-topic research @recsys --resume            # Resume latest interrupted session
/search-topic research @recsys --resume <session>  # Resume specific session
/search-topic sessions @recsys                 # List all sessions for a topic
```

Examples:
- `/search-topic CAP theorem` - Web search for CAP theorem info
- `/search-topic list` - Show all topics with document counts
- `/search-topic research system-design/recommendation-system` - Full research pipeline (new session)
- `/search-topic research @recsys --name "deep-dive-v2"` - Named session
- `/search-topic research @recsys --questions-only` - Generate questions only
- `/search-topic sessions @recsys` - List all research sessions for topic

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

| Topic | Documents | Sessions | Latest Session |
|-------|-----------|----------|----------------|
| system-design/recommendation-system | 41 files | 3 | 2026-01-25_14-00-00 (205 Q) |
| system-design/caching | 5 files | 1 | 2026-01-24_09-00-00 (45 Q) |
| algorithms | 1 file | 0 | - |
| behavioral | 1 file | 0 | - |

### Quick Aliases
- `@recsys` → system-design/recommendation-system
- `@llm` → ml/llm-from-scratch

### Usage
```
/search-topic <topic>              # Web search single topic
/search-topic research <folder>    # Start NEW research session
/search-topic sessions <folder>    # List all sessions for topic
/search-topic research @alias      # Use alias
```
```

---

## Workflow: List Sessions (`/search-topic sessions <topic>`)

When argument is `sessions <topic>`:

1. **Resolve alias**: If topic starts with `@`, expand
2. **Read latest.yaml**: Load session list from `research-output/<topic>/latest.yaml`
3. **Display session details**

### Sessions Output Format

```markdown
## Research Sessions: system-design/recommendation-system

| Session | Status | Questions | Created | Completed |
|---------|--------|-----------|---------|-----------|
| **2026-01-25_14-00-00** (latest) | complete | 205 | Jan 25, 14:00 | Jan 25, 15:30 |
| 2026-01-25_10-30-00 | complete | 45 | Jan 25, 10:30 | Jan 25, 11:00 |
| focus-itemcf | in_progress | 30/50 | Jan 25, 15:00 | - |

### Actions
```
/search-topic research @recsys                    # Start new session
/search-topic research @recsys --resume           # Resume latest incomplete
/search-topic research @recsys --resume focus-itemcf  # Resume specific session
/quiz @recsys --from-research                     # Quiz from latest session
/quiz @recsys --from-research --session focus-itemcf  # Quiz from specific session
```
```

---

## Workflow: Research Folder (`/search-topic research <folder>`)

**Core Idea**: Questions drive the research. Questions generated from documents become quiz questions.

### Research Output Structure

Each research run creates a **new session** with a timestamp or custom name. This prevents overwrites and allows multiple research approaches on the same topic.

```
research-output/
├── <topic>/
│   ├── latest.yaml                    # Points to most recent session
│   │
│   └── sessions/
│       ├── 2026-01-25_10-30-00/       # Auto-named session (timestamp)
│       │   │
│       │   │  ═══════════════════════════════════════
│       │   │  INTERMEDIATE RESULTS (Resources + Plan)
│       │   │  ═══════════════════════════════════════
│       │   │
│       │   ├── session.yaml           # Session metadata
│       │   ├── topics.yaml            # Document index
│       │   ├── research-plan.yaml     # Questions to research + status
│       │   ├── resources/             # Raw resources gathered
│       │   │   ├── web/               # Web search results (cached)
│       │   │   │   ├── amazon-itemcf.md
│       │   │   │   └── index.yaml     # URL → file mapping with fetch date
│       │   │   └── source-extracts/   # Excerpts from user's documents
│       │   │       └── <doc>-extracts.yaml
│       │   │
│       │   │  ═══════════════════════════════════════
│       │   │  FINAL RESULTS (Consolidated Knowledge)
│       │   │  ═══════════════════════════════════════
│       │   │
│       │   ├── knowledge.md           # Consolidated knowledge document
│       │   └── quiz-bank.yaml         # Quiz Q&A with full source tracking
│       │
│       ├── 2026-01-25_14-00-00/       # Another session (same day)
│       │   └── ...
│       │
│       └── focus-itemcf/              # Custom-named session (--name flag)
│           └── ...
```

**latest.yaml format:**
```yaml
# Points to the most recent completed session
latest_session: "2026-01-25_14-00-00"
updated: "2026-01-25T14:30:00Z"
all_sessions:
  - name: "2026-01-25_10-30-00"
    status: complete
    questions: 205
    created: "2026-01-25T10:30:00Z"
  - name: "2026-01-25_14-00-00"
    status: complete
    questions: 45
    created: "2026-01-25T14:00:00Z"
  - name: "focus-itemcf"
    status: in_progress
    questions: 30
    created: "2026-01-25T15:00:00Z"
```

**session.yaml format:**
```yaml
session_name: "2026-01-25_10-30-00"
topic: "system-design/recommendation-system"
created: "2026-01-25T10:30:00Z"
completed: "2026-01-25T11:45:00Z"  # null if in_progress
status: complete  # pending | in_progress | complete
config_snapshot:
  questions_per_document: 5
  web_research_enabled: true
stats:
  documents_scanned: 41
  questions_generated: 205
  questions_answered: 205
  from_source: 150
  from_web: 55
```

### Phase 1: Discovery & Session Creation

1. **Read config**: Load `config/research-config.yaml`
2. **Resolve alias**: If topic starts with `@`, expand using config aliases
3. **Create session**:
   - Generate session name (timestamp or from `--name` flag)
   - Create directory: `research-output/<topic>/sessions/<session-name>/`
   - Create `session.yaml` with metadata
4. **Scan folder**: Glob `knowledge/<folder>/**/*.md`
5. **Count and validate**: Ensure files exist
6. **Generate topics.yaml**: Document index
7. **Update latest.yaml**: Add session to list, set as latest if first or complete

**topics.yaml format:**
```yaml
topic: recommendation-system
path: knowledge/system-design/recommendation-system
session: "2026-01-25_10-30-00"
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
3. Check `research-output/<topic>/latest.yaml` for research status and session count
4. Load aliases from config
5. Display formatted list with session counts

### If argument starts with `sessions`:
1. Parse topic from remaining args
2. Resolve alias if topic starts with `@`
3. Read `research-output/<topic>/latest.yaml`
4. If no sessions exist, show message and suggest starting research
5. Display all sessions with status, question counts, and dates

### If argument starts with `research`:
1. Parse remaining args for folder and options (`--name`, `--questions-only`, `--resume`)
2. Load `config/research-config.yaml`
3. Resolve alias if topic starts with `@`
4. Validate folder exists and has `.md` files

5. **If --resume**:
   - If session name provided: load that session's `research-plan.yaml`
   - Otherwise: find latest incomplete session from `latest.yaml`
   - If no incomplete session, error with message
   - Skip to first unanswered question
   - Continue Phase 3

6. **Otherwise (new session)**:
   - Generate session name (timestamp or from `--name` flag)
   - Create session directory: `research-output/<topic>/sessions/<session-name>/`
   - Create `session.yaml` with metadata
   - Update `latest.yaml` to track new session

7. **If --questions-only**:
   - Run Phase 1 (Discovery & Session Creation) and Phase 2 (Question Generation)
   - Mark session status as `questions_only`
   - Stop and show summary

8. **Full research**:
   - Run all phases: Discovery → Question Generation → Research → Quiz Creation
   - Show progress during research phase
   - Save all intermediate and final results to session folder
   - Update `session.yaml` with completion stats
   - Update `latest.yaml` to mark as latest complete session

9. Display summary with session path when complete

### Otherwise (single topic search):
1. Take the topic from `$ARGUMENTS`
2. Use WebSearch to find authoritative sources
3. Use WebFetch to get detailed information from top results
4. Synthesize into the single topic output format
5. Present to user
6. Ask if they want to save to `knowledge/` folder
