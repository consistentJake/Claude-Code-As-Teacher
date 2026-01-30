# Ranking in Recommendation Systems: Comprehensive Knowledge Base

## Session Information
- **Topic**: system-design/recommendation-system/rank
- **Generated**: 2026-01-25
- **Documents Processed**: 6
- **Questions Researched**: 30

---

## 1. Multi-Task Learning: MMoE (Multi-gate Mixture-of-Experts)

### What is MMoE?

MMoE is a multi-task learning architecture that explicitly learns task relationships through shared expert networks and task-specific gating mechanisms.

> **Source**: shusenwang__排序02Multi-gate Mixture-of-Experts MMoE_subtitles_finalsummary.md
> "MMoE模型通过引入多个专家神经网络和门控机制,对不同目标任务提供不同的特征组合,是多目标排序领域的重要改进模型。"

### Architecture

1. **Expert Networks**: Multiple feed-forward networks (typically 4 or 8) that share the same input but have independent parameters
2. **Gate Networks**: Task-specific networks with softmax activation that produce weights for expert outputs
3. **Tower Networks**: Task-specific output heads that process weighted expert combinations

> **Source**: [Google Research - MMoE Paper](https://research.google/pubs/modeling-task-relationships-in-multi-task-learning-with-multi-gate-mixture-of-experts/)
> The expert submodels are shared across all tasks, while the gating networks are task-specific. Each task also has a task-specific "tower" to decouple the optimization for tasks.

### Gate Mechanism

- Input features → Gate network → Softmax → Weights (p1, p2, p3)
- Weighted combination: p1×x1 + p2×x2 + p3×x3
- Each task has its own gate, so N tasks require N gate networks

> **Source**: shusenwang__排序02Multi-gate Mixture-of-Experts MMoE_subtitles_finalsummary.md
> "softmax输出满足概率分布性质:元素大于0且相加等于1"

### Polarization Problem

**Problem**: Softmax outputs become extreme (one value ≈ 1, others ≈ 0), causing:
- Only one expert is used per task
- Some experts become "dead" (never activated)
- Model degrades to simple multi-task model without expert fusion

**Solution**: Apply dropout (10% probability) to softmax outputs during training
- Forces model to rely on multiple experts
- If polarized expert is dropped, predictions become poor
- Network learns to avoid polarization to maintain accuracy

> **Source**: [YouTube paper on polarization solution]
> "使用dropout后基本能避免极化发生"

### Industry Applications

| Company | Application |
|---------|-------------|
| Google | YouTube video recommendations (engagement + satisfaction) |
| Google Play | App recommendations (CTR + install rate) |
| Pinterest | Ads engagement modeling |

> **Source**: [Pinterest Engineering Blog](https://medium.com/pinterest-engineering/multi-gate-mixture-of-experts-mmoe-model-architecture-and-knowledge-distillation-in-ads-08ec7f4aa857)

### Practical Considerations

- MMoE is NOT guaranteed to improve results
- Effectiveness depends on implementation quality and business scenario fit
- Many companies tried MMoE but found no improvement in their context

---

## 2. Score Fusion Methods

### Three Main Approaches

#### 1. Simple Weighted Sum
```
Score = w1×P_click + w2×P_like + w3×P_share + ...
```
- Most basic approach
- Weights are hyperparameters tuned via A/B testing

#### 2. CTR-Weighted Sum
```
Score = P_click × (w1×P_like + w2×P_share + ...)
```
- Click probability acts as a multiplier
- Emphasizes CTR importance in final score

#### 3. TikTok Fusion Formula
```
Score = Σ(P_task × V_task)
```
Where P_task is predicted probability/value and V_task is business weight

> **Source**: shusenwang__排序03预估分数融合_subtitles_finalsummary.md
> "TikTok融分公式,其中p_time代表预估观看时长等指标"

### 2026 TikTok Algorithm Insights

> **Source**: [Buffer - TikTok Algorithm Guide](https://buffer.com/resources/tiktok-algorithm/)
> Watch time and completion rate account for approximately 40-50% of the algorithm weight. Videos watched to completion signal exceptional quality.

---

## 3. Video Watch Time Modeling (YouTube Method)

### Why Watch Time > CTR

> **Source**: shusenwang__排序04视频播放建模_subtitles_finalsummary.md
> "对于视频内容排序,播放时长和完播率是最主要的两个指标,其重要性超过点击率和交互率"

### Mathematical Formulation

1. **Full-connected layer output**: z (real number, can be positive or negative)
2. **Sigmoid transform**: p = exp(z) / (1 + exp(z))
3. **Target definition**: y = t / (1 + t), where t is actual watch time
4. **Loss function**: Cross-entropy between p and y
5. **Key insight**: When p = y, exp(z) = t

### Training vs. Inference

| Phase | Operation |
|-------|-----------|
| Training | Compute p = sigmoid(z), minimize cross-entropy loss |
| Inference | Directly use exp(z) as watch time prediction |

> **Source**: [YouTube Deep Neural Networks Paper](https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/)
> The logistic regression loss is weighted by the observed watch time. If a video was watched, its weight is given by the observed watch time.

### Completion Rate Modeling

**Two Approaches**:

1. **Regression**: Completion rate = actual time / total duration (0 to 1)
2. **Binary Classification**: Define threshold (e.g., 80%), classify as complete/incomplete

**Important**: Raw completion rate cannot be used directly - must be adjusted for video length
- Longer videos naturally have lower completion rates
- Apply adjustment function f(video_length) to normalize

---

## 4. Ranking Model Features

### Five Feature Categories

| Category | Description | Examples |
|----------|-------------|----------|
| **User Profile** | User attributes from profile database | User ID embedding, demographics, interests |
| **Item Profile** | Item attributes from profile database | Item ID embedding, content, quality scores |
| **User Statistics** | Aggregated user behavior | CTR by time window, CTR by category |
| **Item Statistics** | Aggregated item performance | Exposure count, click rate, like rate |
| **Context Features** | Real-time session information | Location, time, device info |

### User ID Embedding

> **Source**: shusenwang__排序05排序模型的特征_subtitles_finalsummary.md
> "用户ID是排序中最重要的特征之一,虽然ID本身不携带任何有用信息,但模型学到的ID embedding向量对召回和排序模型有很重要的影响"

- Typically 32-bit or 64-bit vectors
- Captures latent user preferences through learned representation

### Statistical Features - Time Granularity

| Time Window | Captures |
|-------------|----------|
| 30 days | Medium-term interests |
| 7 days | Short-term interests |
| 1 day | Recent interests |
| 1 hour | Real-time interests |

### Statistical Features - Category Bucketing

- **Content type**: Image vs. video click rates
- **Category**: Beauty, food, tech click rates per user
- **Audience**: Male vs. female click rates per item

### Feature Processing

| Feature Type | Processing Method |
|--------------|-------------------|
| Discrete (low cardinality) | Direct embedding (categories, keywords) |
| Discrete (high cardinality) | Embedding with memory optimization (user ID, item ID) |
| Continuous (normal distribution) | Bucketing → one-hot/embedding |
| Continuous (long-tail) | log(1+x) transform to handle outliers |

> **Source**: shusenwang__排序05排序模型的特征_subtitles_finalsummary.md
> "很多统计指标都是长尾分布,以曝光数为例,大多数笔记只有几百次曝光,但少数笔记有几百万次曝光"

### Feature Coverage

- Ideal: 100% coverage (no missing features)
- Reality: Most features have missing values
- Solutions: Improve collection, set meaningful defaults
- Important features with higher coverage → significant model improvement

---

## 5. System Architecture

### Database Pressure Analysis

| Database | Pressure | Reason |
|----------|----------|--------|
| User Profile | Low | Only 1 user per request |
| Item Profile | High | Hundreds of items per request |
| User Statistics | Low | Only 1 user per request |
| Item Statistics | High | Hundreds of items per request |

### Caching Strategy

| Data Type | Cacheable | Reason |
|-----------|-----------|--------|
| User Profile | Yes (local) | Static, rarely changes |
| Item Profile | Yes (local) | Static, rarely changes |
| Statistics | No | Dynamic, real-time updates required |

---

## 6. Coarse Ranking vs. Fine Ranking

### Key Differences

| Aspect | Coarse Ranking (粗排) | Fine Ranking (精排) |
|--------|----------------------|---------------------|
| Input Size | Thousands of items | Hundreds of items |
| Inference Cost | Must be small | Can be large |
| Model Size | Small/medium | Large, complex |
| Accuracy | Lower (acceptable) | Must be high |
| Purpose | Initial filtering | Final decision |

> **Source**: shusenwang__排序06粗排模型_subtitles_finalsummary.md
> "粗排的目的是做初步筛选,而不是真正决定把哪些笔记曝光给用户"

### Early Fusion vs. Late Fusion

| Approach | Description | Pros | Cons |
|----------|-------------|------|------|
| Early Fusion | Concatenate all features → single neural network | Higher accuracy | High computation (N inferences) |
| Late Fusion | Separate towers for user/item → combine at end | Low computation | Lower accuracy |

---

## 7. Three-Tower Model for Coarse Ranking

### Architecture

```
User Features + Context → User Tower → Vector A
Item Features → Item Tower → Vector B
Statistics + Cross Features → Cross Tower → Vector C

[A, B, C] → Concatenate + Cross → Upper Network → Multiple Heads → Predictions
```

### Tower Design Principles

| Tower | Size | Reason |
|-------|------|--------|
| User Tower | Can be large | Only 1 inference per request |
| Item Tower | Can be large | Vectors cached in Redis (99% hit rate) |
| Cross Tower | Must be small | N inferences required, no caching |
| Upper Network | Optimized | N inferences, main computation bottleneck |

### Caching Strategy

> **Source**: shusenwang__排序06粗排模型_subtitles_finalsummary.md
> "物品塔输出的向量预先缓存在Redis server上,只有当没有命中缓存时才需要物品塔做推理。实际上缓存命中率非常高达99%"

### Inference Count Summary

| Component | Inferences |
|-----------|------------|
| User Tower | 1 |
| Item Tower | ~dozens (only cache misses) |
| Cross Tower | N (thousands) |
| Upper Network | N (thousands) |

---

## 8. Learning to Rank Paradigms

### Three Approaches

| Paradigm | Description | Examples |
|----------|-------------|----------|
| Pointwise | Predict absolute relevance per item | Logistic Regression, Neural Networks |
| Pairwise | Compare item pairs, learn relative order | RankNet, LambdaRank |
| Listwise | Optimize entire ranked list directly | ListNet, LambdaMART |

> **Source**: ranking-fundamentals-overview.md
> "Pointwise is simplest but ignores item interactions; Pairwise better aligns with ranking tasks since ranking is inherently about relative ordering"

---

## 9. Wide & Deep vs. DeepFM

### Architecture Comparison

| Model | Wide Component | Deep Component | Feature Engineering |
|-------|----------------|----------------|---------------------|
| Wide & Deep | Logistic Regression | DNN | Manual crosses required |
| DeepFM | Factorization Machine | DNN | Automatic |

> **Source**: [Shaped Blog - DLRM-Style Models](https://www.shaped.ai/blog/mastering-feature-interactions-a-deep-dive-into-dlrm-style-ranking-models-wide-deep-deepfm-etc)
> "DeepFM inherits the advantages of Wide & Deep and replaces the LR model of the Wide part with an FM model, avoiding artificial feature engineering"

### Performance

> **Source**: [DeepFM Paper](https://arxiv.org/abs/1804.04950)
> DeepFM outperforms Wide & Deep by more than 0.42% in Logloss. In Huawei App Market A/B test, DeepFM led to >10% CTR improvement.

---

## 10. Ranking Evaluation Metrics

### Key Metrics

| Metric | What It Measures | Best For |
|--------|------------------|----------|
| **NDCG@K** | Quality of ranking with position weighting | When relevance is graded (not binary) |
| **MRR** | Position of first relevant item | "I'm feeling lucky" scenarios |
| **MAP** | Average precision across recall levels | General recommendation evaluation |
| **Precision@K** | Proportion of relevant items in top K | Simple relevance |
| **Recall@K** | Coverage of relevant items in top K | Completeness |

> **Source**: [Shaped Blog - Evaluating Recommendation Systems](https://www.shaped.ai/blog/evaluating-recommendation-systems-map-mmr-ndcg)
> "MRR gives an indication of the average rank of your algorithm, which can be a helpful way of communicating when a user is most likely to see their first relevant item"

### NDCG Deep Dive

- DCG = Σ (relevance_i / log2(i+1))
- NDCG = DCG / Ideal DCG
- Penalizes relevant items appearing lower in the list
- Range: 0 to 1 (1 = perfect ranking)

> **Source**: [Evidently AI - NDCG Explained](https://www.evidentlyai.com/ranking-metrics/ndcg-metric)
> "NDCG is similar to MAP but is more sensitive to rank order because it takes into account the position of relevant items"

---

## 11. Re-Ranking Considerations

After model scoring, additional adjustments:

1. **Freshness**: Boost newer content
2. **Diversity**: Prevent monotonous recommendations
3. **Fairness**: Mitigate algorithmic bias
4. **Business Rules**: Filter inappropriate content, apply constraints

---

## Sources

### Source Documents
- shusenwang__排序02Multi-gate Mixture-of-Experts MMoE_subtitles_finalsummary.md
- shusenwang__排序03预估分数融合_subtitles_finalsummary.md
- shusenwang__排序04视频播放建模_subtitles_finalsummary.md
- shusenwang__排序05排序模型的特征_subtitles_finalsummary.md
- shusenwang__排序06粗排模型_subtitles_finalsummary.md
- ranking-fundamentals-overview.md

### Web References
- [Google Research - MMoE Paper](https://research.google/pubs/modeling-task-relationships-in-multi-task-learning-with-multi-gate-mixture-of-experts/)
- [Pinterest Engineering - MMoE in Ads](https://medium.com/pinterest-engineering/multi-gate-mixture-of-experts-mmoe-model-architecture-and-knowledge-distillation-in-ads-08ec7f4aa857)
- [YouTube Deep Neural Networks Paper](https://research.google/pubs/deep-neural-networks-for-youtube-recommendations/)
- [Shaped Blog - Two-Tower Model](https://www.shaped.ai/blog/the-two-tower-model-for-recommendation-systems-a-deep-dive)
- [Shaped Blog - Evaluating Recommendation Systems](https://www.shaped.ai/blog/evaluating-recommendation-systems-map-mmr-ndcg)
- [Evidently AI - NDCG Explained](https://www.evidentlyai.com/ranking-metrics/ndcg-metric)
- [DeepFM Paper](https://arxiv.org/abs/1804.04950)
- [Alibaba Cloud - Ranking Algorithms](https://www.alibabacloud.com/blog/recommender-system-ranking-algorithms-and-training-architectures_596643)
