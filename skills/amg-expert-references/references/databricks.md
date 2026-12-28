# Databricks reference

Product names change; confirm current names in the docs. Declarative
Automation Bundles (DABs) were formerly Databricks Asset Bundles; Lakeflow
Spark Declarative Pipelines continue Delta Live Tables.

## Design
- Medallion layering (bronze raw/append, silver cleaned/conformed, gold
  consumption); idempotent, incremental loads (Auto Loader, Structured
  Streaming, `MERGE`, `COPY INTO`); schema evolution deliberate; expectations
  or constraints for data quality.
- Delta: prefer liquid clustering over partitioning/Z-order for new tables
  where supported; avoid over-partitioning (small files); use predictive
  optimization on managed tables when enabled; `OPTIMIZE`/`VACUUM` only per
  retention policy; deletion vectors and column mapping have compatibility
  implications for external readers.
- Spark: check the Spark UI/query plan before tuning; fix skew, shuffles,
  broadcast joins, small files and spills from evidence; prefer built-in
  functions over Python UDFs; Photon and serverless where available.
- Use serverless or job compute for jobs, not all-purpose clusters; pin
  runtime versions; set autoscaling/timeouts/budget policies.

## Governance (Unity Catalog)
- Three-level namespace catalog.schema.table; grant to groups, not users;
  least privilege (`USE CATALOG`, `USE SCHEMA`, `SELECT`, `MODIFY`); managed
  tables by default; external locations/storage credentials for external data;
  volumes for files; lineage, system tables and audit logs for observability;
  row filters/column masks for sensitive data.
- Never print or commit tokens; use secret scopes or workload identity/OAuth.
  Auth via `databricks auth login` profiles; confirm the target profile.

## Delivery
- Bundles: `databricks.yml` with targets (dev/staging/prod), variables and
  resources (jobs, pipelines, dashboards). Flow:
  `databricks bundle validate` -> `databricks bundle deploy -t <target>` ->
  `databricks bundle run`. Deploy/run to shared or prod targets only with
  approval.
- Test transformations as plain functions locally (pytest, Databricks
  Connect); keep notebooks thin.
- Jobs (Lakeflow Jobs): task dependencies, retries, parameters, alerts,
  file-arrival/continuous triggers.

## SQL
Databricks SQL warehouses (serverless preferred), `MERGE`,
materialized views/streaming tables, metric views for governed KPIs,
`EXPLAIN` and Query Profile for tuning.

## Sources
- Docs hub: https://docs.databricks.com/
- Bundles: https://docs.databricks.com/aws/en/dev-tools/bundles
- Pipelines tutorial: https://docs.databricks.com/aws/en/dev-tools/bundles/pipelines-tutorial
- Unity Catalog: https://docs.databricks.com/aws/en/data-governance/unity-catalog/
- Delta Lake: https://docs.databricks.com/aws/en/delta/
- Liquid clustering: https://docs.databricks.com/aws/en/delta/clustering
- Lakeflow Spark Declarative Pipelines: https://docs.databricks.com/aws/en/dlt/
- Jobs: https://docs.databricks.com/aws/en/jobs/
- Structured Streaming: https://docs.databricks.com/aws/en/structured-streaming/
- Optimizations: https://docs.databricks.com/aws/en/optimizations/
- CLI: https://docs.databricks.com/aws/en/dev-tools/cli/
