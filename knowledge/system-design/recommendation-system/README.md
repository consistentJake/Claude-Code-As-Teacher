# Recommendation System Materials

## Using `/search-topic` with This Folder

**Key distinction - two different modes:**

| Command | What It Does |
|---------|--------------|
| `/search-topic <topic>` | Web search only. Does NOT read your files. |
| `/search-topic research <folder>` | Reads your files, generates questions, researches answers. |

### Examples

```bash
# WRONG - just searches web for "rank", ignores your files
/search-topic knowledge/system-design/recommendation-system/rank

# CORRECT - reads your files and builds quiz bank from them
/search-topic research knowledge/system-design/recommendation-system/rank

# Using alias (if configured)
/search-topic research @recsys
```

### Research Mode Options

```bash
/search-topic research <folder>                 # Full pipeline
/search-topic research <folder> --questions-only  # Generate questions, don't research yet
/search-topic research <folder> --resume          # Resume interrupted research
```

---

## Folder Structure

```
recommendation-system/
├── basic/              # Fundamentals, pipeline overview, A/B testing
├── recall/             # Retrieval/candidate generation (ItemCF, Swing, Two-Tower, etc.)
├── rank/               # Ranking models (MMoE, score fusion, coarse ranking)
├── improveMetrics/     # Methods to improve metrics (diversity, special users)
└── (root)              # Cold start, feature crossing, behavior sequences, reranking
```

---

## Adding Materials

Suggested content:
- Video transcripts
- Notes from courses
- Architecture diagrams (as markdown descriptions)
- Trade-off analysis
- Real-world case studies (Netflix, YouTube, Spotify, etc.)

Suggested file naming:
- `netflix-recsys-transcript.md`
- `collaborative-filtering-notes.md`
- `content-based-vs-cf.md`
