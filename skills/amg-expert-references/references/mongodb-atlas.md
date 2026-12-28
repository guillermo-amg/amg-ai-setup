# MongoDB Atlas reference

Confirm server version and cluster tier first; features differ (e.g. Search,
Vector Search, time series, queryable encryption).

## Schema design
- Design from the workload: list queries/writes and their frequency, then
  shape documents so data accessed together is stored together.
- Embed for 1:1/1:few, bounded arrays and atomic updates; reference for
  many-to-many, independently accessed or unbounded data. Avoid unbounded
  arrays, very large documents (16 MB limit), excessive collections and
  indexes, and `$lookup`-heavy designs that mimic joins.
- Patterns: bucket (time series/IoT), computed, extended reference,
  subset, outlier, approximation, attribute, polymorphic, schema versioning.
  Prefer native time series collections for measurements.
- Use schema validation (`$jsonSchema`) with a deliberate validation level
  and action; plan schema migrations as versioned, resumable steps.

## Indexes and queries
- ESR guideline for compound indexes: Equality, Sort, Range. Cover queries
  where practical; remove redundant/unused indexes (they cost writes and RAM).
- Use `explain("executionStats")`: compare `totalDocsExamined` and
  `keysExamined` to `nReturned`; avoid COLLSCAN on large collections and
  in-memory sorts. Atlas Performance Advisor, Query Profiler and Index
  Suggestions give evidence; do not create indexes from guesses.
- Partial, sparse, TTL and wildcard indexes only for matching use cases.
  Building indexes on shared clusters needs approval.

## Aggregation
Filter and project early (`$match` first so indexes are used); mind `$group`
memory limits; avoid `$unwind` on huge arrays; `$merge`/`$out` write data and
need approval.

## Atlas Search and Vector Search
- Atlas Search (Lucene) via `$search`/`$searchMeta` with an Atlas Search
  index (mappings, analyzers); it is separate from regular indexes.
- Vector Search via `$vectorSearch` with a vector index (dimensions and
  similarity must match the embedding model); pre-filter on indexed filter
  fields; tune `numCandidates`/`limit`; evaluate recall on real queries.

## Operations and security
- Replica sets, write concern `majority` and read concern for consistency;
  transactions only where needed; sharding needs a high-cardinality,
  evenly distributed shard key chosen carefully.
- Backups: Cloud Backup snapshots and point-in-time restore; test restores.
- Security: least-privilege database users, IP access list or private
  endpoints, TLS, encryption at rest, auditing; never embed credentials in
  code or prompts.
- Monitoring: Atlas metrics, alerts, slow queries, connections, oplog window,
  disk and IOPS; right-size tiers from observed metrics.

## Sources
- Data modeling: https://www.mongodb.com/docs/manual/data-modeling/
- Schema design process: https://www.mongodb.com/docs/manual/data-modeling/schema-design-process/
- Design patterns: https://www.mongodb.com/docs/manual/data-modeling/design-patterns/
- ESR rule: https://www.mongodb.com/docs/manual/tutorial/equality-sort-range-rule/
- Explain results: https://www.mongodb.com/docs/manual/reference/explain-results/
- Aggregation: https://www.mongodb.com/docs/manual/aggregation/
- Atlas Search: https://www.mongodb.com/docs/atlas/atlas-search/
- Vector Search: https://www.mongodb.com/docs/atlas/atlas-vector-search/
- Performance Advisor: https://www.mongodb.com/docs/atlas/performance-advisor/
- Atlas security: https://www.mongodb.com/docs/atlas/security/
- Atlas backup: https://www.mongodb.com/docs/atlas/backup-restore-cluster/
- Sharding: https://www.mongodb.com/docs/manual/sharding/
- MongoDB agent skills (reuse if installed): https://github.com/mongodb/agent-skills
