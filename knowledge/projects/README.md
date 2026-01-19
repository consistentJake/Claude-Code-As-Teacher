# Projects Knowledge Base

Document your personal projects here for mock interview deep-dives.

## What to Include

For each project you want to discuss in interviews:
- **Architecture overview**: High-level system design
- **Technical decisions**: Why you chose specific technologies
- **Your contributions**: What YOU specifically built
- **Challenges faced**: Problems you encountered and solved
- **Trade-offs made**: Decisions with pros and cons
- **Impact achieved**: Quantifiable results

## How the Teacher Uses These

In `/interviewer` mode, the teacher will:
1. Read your project documentation
2. Ask probing questions about your decisions
3. Challenge your trade-offs and assumptions
4. Simulate real interview pressure
5. Give feedback on your explanations

## Suggested Structure

For each project, create a file like:

```
projects/
├── project-1-[name].md
├── project-2-[name].md
└── project-3-[name].md
```

## Project Documentation Template

```markdown
# Project: [Name]

## Overview
[2-3 sentence description of what the project does]

## My Role
[Your specific position and scope of responsibility]

## Tech Stack
- **Frontend**: [technologies]
- **Backend**: [technologies]
- **Database**: [technologies]
- **Infrastructure**: [cloud, deployment, etc.]

## Architecture
[High-level description or diagram of how components interact]

## Key Technical Decisions

### Decision 1: [Topic]
- **Options considered**: [alternatives]
- **Choice made**: [what you chose]
- **Rationale**: [why this choice]
- **Trade-offs**: [what you gave up]

### Decision 2: [Topic]
...

## Challenges & Solutions

### Challenge 1: [Problem]
- **Impact**: [why this mattered]
- **Solution**: [what you did]
- **Result**: [outcome]

## Impact & Metrics
- [Metric 1]: [number/percentage]
- [Metric 2]: [number/percentage]
- [Metric 3]: [number/percentage]

## Lessons Learned
- [Key takeaway 1]
- [Key takeaway 2]

## Common Interview Questions for This Project
- Why did you choose [technology]?
- How would you scale this?
- What would you do differently?
- How did you handle [specific challenge]?
```

## Tips

- Be ready to go deep on 2-3 projects
- Know your architecture cold (draw it from memory)
- Have metrics ready (don't say "we improved performance" - say "reduced latency by 40%")
- Prepare for "what would you do differently" questions
- Know the trade-offs of your technology choices
