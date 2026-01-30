# Ranking in Recommendation Systems

## Core Concepts

**Ranking is the critical stage** where candidate items are scored and ordered to present the most relevant recommendations to users. It sits between retrieval (candidate generation) and final presentation in a multi-stage recommendation pipeline.

**Three Learning to Rank (LTR) paradigms:**
- **Pointwise**: Treat each item independently, predict absolute relevance (e.g., Logistic Regression, GBDTs)
- **Pairwise**: Compare item pairs to learn relative ordering (e.g., RankNet, LambdaRank)
- **Listwise**: Optimize entire ranked lists directly (e.g., ListNet, LambdaMART)

## Interview Context

**Why interviewers ask about this:**
- Ranking directly impacts user engagement and business metrics
- Tests understanding of ML optimization objectives vs. business goals
- Reveals knowledge of production system constraints (latency, computational cost)

**Common variations:**
- "Design a ranking system for a feed/search results"
- "How would you handle positional bias in ranking?"
- "Walk me through multi-stage ranking architecture"

**Typical follow-up questions:**
- "How do you handle the cold-start problem in ranking?"
- "What metrics would you optimize for? How do you balance multiple objectives?"
- "How would you incorporate real-time features?"

## Key Points to Remember

- **Pointwise is simplest** but ignores item interactions; good for first-stage ranking due to computational efficiency
- **Pairwise better aligns with ranking tasks** since ranking is inherently about relative ordering
- **Listwise optimizes what you care about** (NDCG, MAP) directly but is computationally expensive
- **Multi-stage funnel** is standard in industry: Instagram uses 3-pass (150 → 50 → 25 candidates), YouTube uses 2-stage (candidate generation → ranking)
- **Wide & Deep networks** combine memorization (wide) with generalization (deep)
- **DeepFM** merges FM's feature interaction modeling with deep learning

## Common Ranking Models (Evolution)

| Model | Key Innovation |
|-------|----------------|
| Logistic Regression | Simple, interpretable baseline |
| FM (Factorization Machine) | Feature interactions via embeddings |
| LR + GBDT | Feature crosses + tree-based learning |
| Wide & Deep | Linear + DNN for memorization + generalization |
| DeepFM | FM + DNN without manual feature engineering |
| DCN (Deep & Cross) | Automatic feature crosses |

## Trade-offs to Know

| Consideration | Trade-off |
|---------------|-----------|
| **Accuracy vs. Diversity** | Optimizing solely for relevance leads to filter bubbles |
| **Latency vs. Model Complexity** | Deeper models improve accuracy but increase serving latency |
| **Online vs. Offline Training** | Real-time adaptation vs. stability and verified performance |
| **Exploration vs. Exploitation** | Discovering new preferences vs. serving known interests |

## Re-Ranking Considerations

The final re-ranking stage addresses:
- **Freshness**: Boost newer content
- **Diversity**: Prevent monotonous recommendations
- **Fairness**: Mitigate algorithmic bias
- **Business rules**: Filter inappropriate content, apply constraints

## Evaluation Metrics

| Metric | What It Measures |
|--------|------------------|
| **NDCG@K** | Quality of ranking, weighted by position |
| **MRR** | How soon the first relevant item appears |
| **Precision@K** | Proportion of relevant items in top K |
| **Recall@K** | Coverage of relevant items in top K |
| **MAP** | Average precision across all relevant ranks |

## Sources

- [Google ML Recommendation: Re-ranking](https://developers.google.com/machine-learning/recommendation/dnn/re-ranking)
- [Aman's AI Journal: Ranking/Scoring](https://aman.ai/recsys/ranking/)
- [Alibaba Cloud: Ranking Algorithms and Training Architectures](https://www.alibabacloud.com/blog/recommender-system-ranking-algorithms-and-training-architectures_596643)
- [Evidently AI: 10 Metrics to Evaluate Recommender Systems](https://www.evidentlyai.com/ranking-metrics/evaluating-recommender-systems)
- [TensorFlow Ranking](https://www.tensorflow.org/ranking)
- [Learning to Rank - Wikipedia](https://en.wikipedia.org/wiki/Learning_to_rank)
- [Shaped: Learning to Rank for Recommender Systems](https://www.shaped.ai/blog/learning-to-rank-for-recommender-systems)
