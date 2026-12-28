# Relational DBA reference

Identify engine and version first (SQL Server, Azure SQL, Fabric Warehouse /
SQL database, PostgreSQL, other). Advice below is engine-neutral unless noted.

## Query tuning
- Start from the actual plan (`EXPLAIN (ANALYZE, BUFFERS)` in PostgreSQL;
  actual execution plan and Query Store in SQL Server). Compare estimated
  vs actual rows; look for scans, key lookups, spills, bad cardinality
  estimates, parameter sniffing and missing/stale statistics.
- Prefer sargable predicates, set-based logic, matching data types (no
  implicit conversions), narrow covering indexes and fewer round trips.
  Test on production-like data volume; never claim "faster" without timings.

## Indexing
Index for the measured workload; each index costs writes and storage. Find
unused/duplicate indexes with `sys.dm_db_index_usage_stats` or
`pg_stat_user_indexes`. Create indexes online/concurrently
(`CREATE INDEX CONCURRENTLY`; `ONLINE = ON` where the edition supports it)
and schedule with approval.

## Migrations
Expand/contract (add nullable, backfill in batches, switch, then remove);
avoid long exclusive locks (`lock_timeout`, short transactions); make scripts
idempotent and versioned; provide a tested rollback; rehearse on a restored
copy; check replicas, CDC and mirroring dependencies.

## Reliability and security
- Backups with tested restores; documented RPO/RTO; HA/DR per engine.
- Least-privilege roles, no shared admin accounts, TLS, auditing, secrets
  outside code; row-level security and masking where applicable.
- Monitor blocking/deadlocks, wait stats, vacuum/bloat (PostgreSQL),
  tempdb/log growth (SQL Server), capacity and connection limits.

## Fabric note
Warehouse and SQL analytics endpoint T-SQL is a subset of SQL Server; check
the documented surface area before proposing features.

## Sources
- SQL Server performance: https://learn.microsoft.com/sql/relational-databases/performance/
- Query Store: https://learn.microsoft.com/sql/relational-databases/performance/monitoring-performance-by-using-the-query-store
- Execution plans: https://learn.microsoft.com/sql/relational-databases/performance/execution-plans
- Azure SQL security: https://learn.microsoft.com/azure/azure-sql/database/security-overview
- Fabric Warehouse T-SQL surface area: https://learn.microsoft.com/fabric/data-warehouse/tsql-surface-area
- PostgreSQL EXPLAIN: https://www.postgresql.org/docs/current/using-explain.html
- PostgreSQL indexes: https://www.postgresql.org/docs/current/indexes.html
- PostgreSQL backup: https://www.postgresql.org/docs/current/backup.html
- PostgreSQL locking: https://www.postgresql.org/docs/current/explicit-locking.html
