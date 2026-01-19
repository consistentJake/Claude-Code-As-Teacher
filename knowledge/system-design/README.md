# System Design Knowledge Base

Place your system design notes, cheat sheets, and learning materials here.

## What to Include

- **Distributed systems notes**: CAP theorem, consistency models, etc.
- **Caching strategies**: Write-through, write-back, cache-aside patterns
- **Load balancing**: Algorithms, health checks, session persistence
- **Database design**: Sharding, replication, SQL vs NoSQL trade-offs
- **API design**: REST best practices, GraphQL patterns
- **Architecture patterns**: Microservices, event-driven, CQRS
- **Real system case studies**: How Netflix/Uber/Twitter solve problems

## How the Teacher Uses These

When you invoke `/quiz system-design/[topic]`, the teacher will:
1. Read your notes on that topic
2. Generate questions based on YOUR materials
3. Verify your answers against what you wrote
4. Identify gaps between your answer and your notes

## Suggested Files

```
system-design/
├── distributed-systems.md    # CAP theorem, consistency, etc.
├── caching-strategies.md     # Caching patterns and when to use
├── load-balancing.md         # Load balancer types and algorithms
├── database-design.md        # SQL vs NoSQL, sharding, replication
├── api-design.md             # REST, GraphQL, gRPC patterns
├── message-queues.md         # Kafka, RabbitMQ, async patterns
└── real-systems/
    ├── url-shortener.md
    ├── twitter-feed.md
    └── netflix-streaming.md
```

## Tips

- Write in your own words (helps retention)
- Include trade-offs for each decision
- Add "interview gotchas" you've encountered
- Note common follow-up questions
