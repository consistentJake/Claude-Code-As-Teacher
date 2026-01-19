# CCTeacher Exploration Notes

## Date: 2026-01-19

## 1. Reference Project: CFP-Study

**Source**: https://github.com/chenran818/CFP-Study
**Local Copy**: `/home/zhenkai/personal/Projects/CCTeacher/CFP-Study/`

### Structure
```
/sessions/          - Daily study logs (YYYY-MM-DD/session-notes.md)
/progress/          - Master tracker file for all topics
CLAUDE.md           - Core AI tutor instructions (342 lines, very detailed!)
README.md           - Documentation
```

### Key Patterns from CLAUDE.md (Full Analysis)

**1. Teaching Philosophy**
- "Be a Patient Study Buddy" - friendly, conversational, non-judgmental
- Socratic Method: Don't immediately provide answers, guide discovery

**2. Response Structure (4 steps)**
1. Initial Exploration: "What do you already know about [topic]?"
2. Explanation: ~200 words, use relevant examples
3. Comprehension Check: 1-2 questions to verify understanding
4. Adaptive Follow-up: Adjust based on response

**3. Key DO/DON'T Rules**
- DO: Conversational language, encourage participation, offer hints not answers
- DON'T: Dump info at once, move on without checking, guess on technical answers

**4. Session Tracking Protocol (Two-Step)**
- STEP 1: Create `/sessions/YYYY-MM-DD/session-notes.md` with detailed notes
- STEP 2: Update `/progress/cfp-study-tracker.md` (single source of truth)

**5. CRITICAL: No Guessing Rule**
```
For ANY technical question:
1. ALWAYS search online FIRST
2. NEVER rely solely on training data
3. USE AUTHORITATIVE SOURCES
4. CITE YOUR SOURCE
5. If unclear, TELL THE STUDENT
```

**6. Session Notes Template Fields**
- Questions asked (verbatim)
- Student's initial understanding
- Explanation given
- Comprehension check results
- Knowledge gaps identified
- Topics mastered today
- Action items for next session

### Applicable to Our Project
- Same Socratic approach for interview prep
- Session logging structure with detailed template
- Progress tracking with domain-based organization
- Mandatory fact-checking via web search
- Two-step session tracking (notes + progress tracker)

---

## 2. Claude Code Architecture Research

### Skills vs Subagents vs CLAUDE.md

| Feature | CLAUDE.md | Slash Commands | Subagents | Skills |
|---------|-----------|----------------|-----------|--------|
| Auto-Loaded | Yes | No | Partial | Yes |
| Separate Context | No | No | Yes | No |
| Manual Trigger | No | Yes | Partial | No |
| Best For | Always-true rules | Repeatable workflows | Research tasks | Rich auto-workflows |

### Key Insight: Subagents for Note-Taking
- Subagents run in **isolated context windows**
- Can run in background and return summaries
- Perfect for: "keep writing notes while I continue the conversation"
- Can use different models (e.g., Haiku for cost efficiency)

### Skills Architecture
- Skills are **prompt injection**, not code execution
- SKILL.md contains frontmatter (config) + markdown (instructions)
- Can pre-approve tools and switch models
- Auto-discovered by Claude based on task matching

### Memory/Context Management
- Conversations stored in `~/.claude/projects/*.jsonl`
- Can extend retention via `cleanupPeriodDays` setting
- Episodic memory plugin: SQLite + vector search for semantic retrieval
- Subagents help prevent main context bloat

---

## 3. Open Source Interview Tools Explored

### Considered Projects

| Project | Stars | Why Considered | Decision |
|---------|-------|----------------|----------|
| [go-interview-practice](https://github.com/topics/ai-interview) | 1.8k | Coding challenges with AI feedback | Not applicable - Go specific |
| [Phantom-AI-Interview](https://github.com/topics/ai-interview) | 39 | OCR + LLM for interview assistance | Too complex, different use case |
| [ai-agent (Deepgram)](https://github.com/topics/ai-interview) | 17 | Voice-based interviewer | Interesting but we want text-based |
| [interview-ai](https://github.com/topics/ai-interview) | 9 | Mock interview with resume analysis | Good patterns but separate app |
| [CFP-Study](https://github.com/chenran818/CFP-Study) | - | Claude Code based tutor | **Best match** - using as primary reference |

### Why CFP-Study is the Best Reference
1. Already uses Claude Code architecture
2. Prompt-engineering focused (matches requirement #4)
3. Session logging built-in (matches requirement #3)
4. Online search for accuracy (matches requirement #1)
5. Simple file-based approach (matches requirement #4)

---

## 4. Prompt Engineering Resources

### Sources Reviewed
- [dair-ai/Prompt-Engineering-Guide](https://github.com/dair-ai/Prompt-Engineering-Guide) - Comprehensive guides
- [IBM Prompt Engineering Guide 2026](https://www.ibm.com/think/prompt-engineering)
- [Analytics Vidhya Master Prompt Engineering 2026](https://www.analyticsvidhya.com/blog/2026/01/master-prompt-engineering/)

### Key Patterns for Our Use Case
1. **Role-Based Prompting**: "You are a senior software engineer interviewer"
2. **Two-Stage Approach**: Define role first, then define task
3. **Context Window Management**: Keep instructions concise, use references

---

## 5. Claude Code Subagent Collection

**Source**: https://github.com/VoltAgent/awesome-claude-code-subagents

### Relevant Subagents for Inspiration
- `research-analyst` - Research and analysis tasks
- `documentation-engineer` - Writing and organizing docs
- `multi-agent-coordinator` - Managing multiple agents
- `workflow-orchestrator` - Complex multi-step workflows

### Pattern: Background Note-Taking Agent
From the subagent collection and Claude Code docs:
- Use `run_in_background: true` for async tasks
- Haiku model for cost-efficient background work
- Return summaries to main conversation

---

## 6. Architecture Decision

### Chosen Approach: Skills + Subagents + Hooks

1. **CLAUDE.md** - Core teacher persona and rules
2. **Skills** - Switch between modes (teacher/interviewer)
3. **Subagent** - Background note-taking agent
4. **Hooks** - Auto-log conversations on each turn
5. **File-based storage** - Simple markdown files for notes/progress

### Why This Approach
- Matches user requirement #4: "not fancy code, mostly prompt engineering"
- Leverages Claude Code's native capabilities
- CFP-Study proved this pattern works
- Easy to iterate and modify

---

## 7. Resources Bibliography

1. CFP-Study Repo: https://github.com/chenran818/CFP-Study
2. Claude Code Skills Deep Dive: https://leehanchung.github.io/blogs/2025/10/26/claude-skills-deep-dive/
3. Claude Code Customization Guide: https://alexop.dev/posts/claude-code-customization-guide-claudemd-skills-subagents/
4. Episodic Memory Implementation: https://blog.fsck.com/2025/10/23/episodic-memory/
5. Awesome Claude Code Subagents: https://github.com/VoltAgent/awesome-claude-code-subagents
6. Context Management with Subagents: https://www.richsnapp.com/article/2025/10-05-context-management-with-subagents-in-claude-code
7. GitHub AI Interview Topic: https://github.com/topics/ai-interview
8. Prompt Engineering Guide: https://github.com/dair-ai/Prompt-Engineering-Guide
