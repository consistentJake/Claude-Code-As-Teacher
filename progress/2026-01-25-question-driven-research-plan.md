# Plan: Question-Driven Research & Quiz System

**Date**: 2026-01-25
**Status**: Approved for implementation

## Overview

Enhance the existing **`search-topic` skill** to become a **research skill** that processes input folders, generates learning questions, researches answers, and produces quizzes. Inspired by open-source deep research projects (LangChain's open_deep_research, HuggingFace smolagents).

**Core Idea**: Questions drive the research. Initial scan generates questions → Research answers them → Questions + Answers = Quiz

---

## Architecture

```
Input Folder → Discovery → Question Generation → Research → Quiz Creation
                  ↓               ↓                  ↓            ↓
             topics.yaml    questions.yaml     answers.md    quiz-bank.yaml
```

### Question-Driven Pipeline

| Phase | Description | Output |
|-------|-------------|--------|
| 1. Discovery | Scan folder, list topics, extract document summaries | `topics.yaml` |
| 2. Question Generation | Generate learning questions from each document | `questions.yaml` |
| 3. Research | Answer questions (from source + web if needed) | `research/<doc>/answers.md` |
| 4. Quiz Creation | Questions + Answers become quiz materials | `quiz-bank.yaml` |

**Key Insight**: The questions we ask during research become the quiz questions. Research is focused exploration, not open-ended.

---

## Files to Modify

### 1. `.claude/commands/search-topic.md` → Enhanced Research Skill

Enhance existing `search-topic` to support folder-based research with question-driven exploration.

**Current**: Single topic web search
**Enhanced**: Folder processing + question generation + research + quiz creation

**New Usage**:
```
/search-topic list                           # List available topics in knowledge/
/search-topic <topic>                        # Original behavior: web search single topic
/search-topic research <folder> [options]    # NEW: Process folder, generate questions, research
/search-topic research @recsys               # Use alias
/search-topic research @recsys --questions-only  # Generate questions, don't research yet
```

### 2. `.claude/commands/quiz.md` → Add List Subcommand

**New Usage**:
```
/quiz list                    # List available topics with material counts
/quiz <topic>                 # Quiz from source materials (existing)
/quiz <topic> --from-research # Quiz from research-generated quiz-bank.yaml
```

---

## New Files to Create

### 1. `config/research-config.yaml` (New Config)

```yaml
research:
  output_dir: "research-output"

  # Question generation settings
  question_generation:
    types:
      - understanding: "What is {concept} and how does it work?"
      - mechanism: "How does {concept} work step by step?"
      - trade_offs: "What are the pros/cons of {concept}?"
      - comparison: "How does {concept} compare to {alternative}?"
      - application: "When should you use {concept}?"
      - real_world: "How do companies like Netflix/Meta use {concept}?"
      - edge_cases: "What are the limitations of {concept}?"
    questions_per_document: 5

  # Web research settings
  web_research:
    enabled: true
    max_queries_per_session: 10
    preferred_sources:
      - "engineering.fb.com"
      - "netflixtechblog.com"
      - "eng.uber.com"
    cache_duration_days: 7

  # Quiz generation from research
  quiz_from_research:
    include_answers: true
    include_citations: true
    difficulty_distribution:
      easy: 30
      medium: 50
      hard: 20

# Topic aliases (shared with quiz)
aliases:
  "@recsys": "system-design/recommendation-system"
  "@llm": "ml/llm-from-scratch"
```

---

## Enhanced search-topic Workflow

### Phase 1: List Topics (`/search-topic list`)

```markdown
## Available Topics for Research

| Topic | Documents | Research Status |
|-------|-----------|-----------------|
| system-design/recommendation-system | 41 files | Not researched |
| algorithms | 1 file | Not researched |
| behavioral | 1 file | Not researched |

### Aliases
- `@recsys` → system-design/recommendation-system
- `@llm` → ml/llm-from-scratch

### Usage
/search-topic research <topic>     # Start research
/search-topic <single-topic>       # Web search (original behavior)
```

### Phase 2: Research Folder (`/search-topic research <folder>`)

**Step 1: Discovery & Question Generation**
```
Reading folder: knowledge/system-design/recommendation-system/
Found 41 documents.

Generating questions from each document...

Document 1: shusenwang__召回01基于物品的协同过滤ItemCF_subtitles_finalsummary.md
  Questions generated:
  1. What is ItemCF and how does it calculate item similarity?
  2. How does ItemCF differ from UserCF in approach and use cases?
  3. What are the limitations of ItemCF for cold-start items?
  4. How do companies like Amazon apply ItemCF at scale?
  5. When should you prefer ItemCF over matrix factorization?

Document 2: shusenwang__召回02Swing模型_subtitles_finalsummary.md
  Questions generated:
  1. What problem does the Swing model solve that ItemCF doesn't?
  2. How does Swing calculate user similarity differently?
  ...

Total: 205 questions generated across 41 documents.

Save questions to research-output/system-design/recommendation-system/questions.yaml? [Y/n]
```

**Step 2: Research Phase (Answer Questions)**
```
Researching answers for 205 questions...

For each question:
1. First check: Is the answer in the source document?
   - If YES: Extract answer from source, cite document
   - If NO: Search web for authoritative answer

Q1: "What is ItemCF and how does it calculate item similarity?"
   Source: Found in document (段落 1-3)
   Answer: [Extracted from user's notes]

Q4: "How do companies like Amazon apply ItemCF at scale?"
   Source: Not in document
   Searching: "Amazon ItemCF recommendation system at scale"
   Answer: [From engineering blog] Amazon uses item-to-item CF with...
   Citation: Amazon AWS Blog, 2019

Progress: [=====>                    ] 25/205 questions answered
```

**Step 3: Quiz Bank Creation**
```
Creating quiz bank from research...

Saved to: research-output/system-design/recommendation-system/quiz-bank.yaml

Summary:
- 205 questions total
- 150 answered from source materials
- 55 answered from web research
- Ready for /quiz @recsys --from-research
```

---

## Research Output: Intermediate vs Final Results

### Distinction: Intermediate → Final

| Stage | What | Purpose | Files |
|-------|------|---------|-------|
| **INTERMEDIATE** | Resources gathered + Research plan | Raw materials for learning | `resources/`, `research-plan.yaml` |
| **FINAL** | Consolidated knowledge + Quiz bank | Ready-to-use learning materials | `knowledge.md`, `quiz-bank.yaml` |

**Critical Rule**: Every piece of information MUST have a source reference. No orphan knowledge.

---

## Research Output Structure

```
research-output/
├── system-design/
│   └── recommendation-system/
│       │
│       │  ═══════════════════════════════════════
│       │  INTERMEDIATE RESULTS (Resources + Plan)
│       │  ═══════════════════════════════════════
│       │
│       ├── topics.yaml               # Document index
│       ├── research-plan.yaml        # Questions to research + status
│       ├── resources/                # Raw resources gathered
│       │   ├── web/                  # Web search results (cached)
│       │   │   ├── amazon-itemcf.md
│       │   │   ├── netflix-recsys.md
│       │   │   └── index.yaml        # URL → file mapping with fetch date
│       │   └── source-extracts/      # Excerpts from user's documents
│       │       ├── itemcf-01-extracts.yaml
│       │       └── swing-02-extracts.yaml
│       │
│       │  ═══════════════════════════════════════
│       │  FINAL RESULTS (Consolidated Knowledge)
│       │  ═══════════════════════════════════════
│       │
│       ├── knowledge.md              # Consolidated knowledge document
│       └── quiz-bank.yaml            # Quiz Q&A with full source tracking
```

---

## Intermediate Results: Detailed Formats

### 1. `research-plan.yaml` (What we want to learn)

```yaml
topic: recommendation-system
created: "2026-01-25T10:00:00Z"
status: in_progress  # pending | in_progress | complete

documents:
  - file: shusenwang__召回01基于物品的协同过滤ItemCF_subtitles_finalsummary.md
    questions:
      - id: q-001
        question: "What is ItemCF and how does it calculate item similarity?"
        status: answered
        answer_source: source_document  # source_document | web_research

      - id: q-002
        question: "How do companies like Amazon apply ItemCF at scale?"
        status: answered
        answer_source: web_research
        web_query: "Amazon item-to-item collaborative filtering"

      - id: q-003
        question: "What's the time complexity of ItemCF similarity computation?"
        status: pending
        answer_source: null
```

### 2. `resources/web/index.yaml` (Web resources gathered)

```yaml
resources:
  - id: web-001
    url: "https://aws.amazon.com/blogs/machine-learning/item-to-item-collaborative-filtering"
    title: "Item-to-Item Collaborative Filtering at Amazon"
    fetched: "2026-01-25T10:15:00Z"
    local_file: "amazon-itemcf.md"
    used_for_questions: ["q-002"]

  - id: web-002
    url: "https://netflixtechblog.com/recommender-systems-2023"
    title: "Netflix Recommender Systems Overview"
    fetched: "2026-01-25T10:20:00Z"
    local_file: "netflix-recsys.md"
    used_for_questions: ["q-005", "q-012"]
```

### 3. `resources/source-extracts/<doc>-extracts.yaml` (Extracts from user's docs)

```yaml
document: shusenwang__召回01基于物品的协同过滤ItemCF_subtitles_finalsummary.md
extracted: "2026-01-25T10:05:00Z"

extracts:
  - id: ext-001
    section: "段落 1"
    content: "ItemCF的核心思想是从用户的行为中挖掘出物品之间的相似性..."
    keywords: ["ItemCF", "物品相似性", "用户行为"]
    used_for_questions: ["q-001"]

  - id: ext-002
    section: "段落 3"
    content: "相似度计算使用余弦相似度..."
    keywords: ["余弦相似度", "cosine similarity"]
    used_for_questions: ["q-001"]
```

---

## Final Results: Detailed Formats

### 1. `knowledge.md` (Consolidated knowledge with full citations)

```markdown
# Recommendation System: ItemCF

## Overview

ItemCF (Item Collaborative Filtering) recommends items based on item-item
similarity derived from user behavior patterns.

> **Source**: shusenwang__召回01...md, 段落 1
> "ItemCF的核心思想是从用户的行为中挖掘出物品之间的相似性"

## How ItemCF Works

1. Build item-item similarity matrix from user interactions
2. For a user, find items similar to their liked items
3. Rank and recommend top similar items

> **Source**: shusenwang__召回01...md, 段落 2-3

## Real-World Applications

### Amazon's Implementation

Amazon uses item-to-item CF with pre-computed similarity tables that update
incrementally as user behavior changes.

> **Source**: [Amazon AWS Blog](https://aws.amazon.com/blogs/...)
> Fetched: 2026-01-25

### Netflix's Approach

Netflix combines ItemCF with matrix factorization and deep learning models.

> **Source**: [Netflix Tech Blog](https://netflixtechblog.com/...)
> Fetched: 2026-01-25
```

### 2. `quiz-bank.yaml` (Quiz Q&A with mandatory source tracking)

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
    source_type: source_document  # source_document | web_research
    source_references:
      - type: user_document
        file: "shusenwang__召回01基于物品的协同过滤ItemCF_subtitles_finalsummary.md"
        section: "段落 1-3"
        excerpt: "ItemCF的核心思想是从用户的行为中挖掘出物品之间的相似性"

  - id: q-002
    question: "How does Amazon apply ItemCF at scale?"
    difficulty: medium
    answer: |
      Amazon uses item-to-item collaborative filtering with:
      - Pre-computed item similarity tables
      - Incremental updates as user behavior changes
      - Combination with content-based features

    # ═══ MANDATORY SOURCE TRACKING ═══
    source_type: web_research
    source_references:
      - type: web_resource
        url: "https://aws.amazon.com/blogs/machine-learning/item-to-item..."
        title: "Item-to-Item Collaborative Filtering at Amazon"
        fetched: "2026-01-25T10:15:00Z"
        local_cache: "resources/web/amazon-itemcf.md"

  - id: q-003
    question: "Compare ItemCF and Swing model approaches"
    difficulty: hard
    answer: |
      ItemCF: Uses cosine similarity on item vectors
      Swing: Addresses the "similar user pair" problem by...

    # ═══ MANDATORY SOURCE TRACKING ═══
    source_type: multiple  # When answer combines multiple sources
    source_references:
      - type: user_document
        file: "shusenwang__召回01...md"
        section: "段落 4"
        excerpt: "..."
      - type: user_document
        file: "shusenwang__召回02Swing模型...md"
        section: "段落 1-2"
        excerpt: "..."
```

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

1. **No orphan answers**: Every `answer` field requires `source_references`
2. **Web sources cached**: All web content saved to `resources/web/`
3. **Excerpts required**: Include the actual text that supports the answer
4. **Timestamps**: All web fetches include `fetched` date for staleness check

---

## Enhanced Quiz Integration

### `/quiz list` - Show Available Topics

```markdown
## Available Quiz Topics

| Topic | Materials | Research | Quiz Bank |
|-------|-----------|----------|-----------|
| system-design/recommendation-system | 41 files | ✓ Complete | 205 questions |
| algorithms | 1 file | ✗ Not done | - |
| behavioral | 1 file | ✗ Not done | - |

### Quick Aliases
- `@recsys` → system-design/recommendation-system

### Usage
/quiz <topic>                 # Quiz from source materials
/quiz <topic> --from-research # Quiz from researched Q&A (includes answers)
```

### `/quiz <topic> --from-research`

Loads quiz-bank.yaml and quizzes user with pre-researched Q&A:
- Shows question
- User answers
- Shows researched answer + source citation
- Compares user answer to researched answer

---

## Implementation Steps

### Phase 1: Enhance search-topic Command
1. Add `list` subcommand to show available topics
2. Add `research <folder>` subcommand for folder processing
3. Implement question generation from documents
4. Implement answer research (source + web)

### Phase 2: Create Config & Output Structure
1. Create `config/research-config.yaml`
2. Create `research-output/` directory structure
3. Define YAML schemas for questions and quiz-bank

### Phase 3: Enhance Quiz Command
1. Add `list` subcommand to quiz
2. Add `--from-research` flag to load quiz-bank.yaml
3. Update quiz display to show researched answers

### Phase 4: Test End-to-End
1. `/search-topic list` - verify topic discovery
2. `/search-topic research @recsys` - verify full pipeline
3. `/quiz @recsys --from-research` - verify quiz from research

---

## Verification Plan

```bash
# 1. List available topics
/search-topic list
# Should show topics with document counts and research status

# 2. Run research on a topic
/search-topic research @recsys
# Should generate questions, research answers, create quiz-bank.yaml

# 3. Check quiz list
/quiz list
# Should show topics with quiz bank status

# 4. Quiz from research
/quiz @recsys --from-research
# Should quiz from quiz-bank.yaml with answers shown
```

---

## Key Design Decisions

| Decision | Rationale |
|----------|-----------|
| Questions drive research | Focused exploration, questions become quiz |
| Enhance search-topic | Reuse existing skill, consistent UX |
| Source-first answering | Prioritize user's materials before web |
| Separate quiz-bank.yaml | Pre-computed Q&A for fast quizzing |
| List subcommands | Discoverability of available topics |

---

## Critical Files Summary

| File | Action | Purpose |
|------|--------|---------|
| `.claude/commands/search-topic.md` | Modify | Add list + research subcommands |
| `.claude/commands/quiz.md` | Modify | Add list + --from-research flag |
| `config/research-config.yaml` | Create | Research settings |
| `config/quiz-config.yaml` | Modify | Add research integration settings |
