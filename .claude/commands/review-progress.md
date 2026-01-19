---
description: Review learning progress and identify gaps
allowed-tools: Read, Grep, Glob
---

# Review Progress Command

Analyze learning progress and identify areas needing attention.

## Usage

```
/review-progress
```

## Workflow

1. **Read the progress tracker** at `progress/interview-tracker.md`
2. **Scan session logs** in `sessions/` for recent activity
3. **Analyze knowledge gaps** that have been identified
4. **Calculate progress** across categories
5. **Generate recommendations** for next focus areas

## Analysis Steps

### 1. Progress Summary
Read the interview-tracker.md and summarize:
- Topics completed vs total per category
- Overall progress percentage
- Recent activity

### 2. Session History
Scan recent sessions to identify:
- Topics covered in the last 5 sessions
- Patterns in what's being studied
- Time since last session

### 3. Gap Analysis
From the knowledge gaps section:
- High priority gaps that haven't been addressed
- How long gaps have been open
- Topics that keep appearing as gaps

### 4. Mock Interview Performance
If mock interviews have been logged:
- Performance trends
- Consistent strengths
- Recurring weaknesses

## Output Format

```markdown
## Progress Review - [Date]

### Overall Progress
| Category | Progress | Status |
|----------|----------|--------|
| System Design | X/Y (Z%) | [On Track/Behind/Ahead] |
| Algorithms | X/Y (Z%) | [Status] |
| Behavioral | X/Y (Z%) | [Status] |

### Recent Activity
- Last session: [Date]
- Topics covered recently: [List]
- Sessions in past week: [Count]

### Knowledge Gaps Analysis

**High Priority (Address Now)**
- [Gap 1] - Open for [X] days
- [Gap 2] - Open for [X] days

**Medium Priority**
- [Gap 3]
- [Gap 4]

### Mock Interview Performance
- Total mock interviews: [Count]
- Average performance: [Rating]
- Strongest area: [Area]
- Needs work: [Area]

### Recommendations

**This Week's Focus:**
1. [Priority 1] - [Why]
2. [Priority 2] - [Why]
3. [Priority 3] - [Why]

**Suggested Next Steps:**
- [Specific action 1]
- [Specific action 2]
```

## Instructions

1. Read `progress/interview-tracker.md`
2. Use Glob to find recent session files: `sessions/*/session-notes.md`
3. Read the last 3-5 session files
4. Calculate statistics and identify patterns
5. Generate the review report
6. Offer to update priorities in the tracker
