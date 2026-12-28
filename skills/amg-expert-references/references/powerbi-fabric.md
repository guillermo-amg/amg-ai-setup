# Power BI and Fabric reference

## Modeling
- Star schema: narrow facts, descriptive dimensions, single-direction
  one-to-many relationships; avoid bidirectional filters and many-to-many
  unless justified. One shared date table marked as such; no auto date/time.
- Business logic in measures, not calculated columns; hide keys and raw
  numeric columns; use explicit measures, display folders, descriptions,
  format strings. Reduce cardinality (split datetime, drop unused columns,
  right data types).
- Storage mode: Import by default; DirectQuery for volume/freshness needs;
  Direct Lake (Fabric) reads Delta tables from OneLake, so table layout
  (compaction, V-Order, row-group size) and fallback to DirectQuery matter.
  Composite models and aggregations for large facts. Decide Import vs
  DirectQuery vs Direct Lake from data size, freshness, source capability and
  security needs.
- Refresh: incremental refresh for large facts; check query folding; avoid
  unnecessary full refresh. Security: RLS/OLS defined on the model; test
  roles ("View as"); Direct Lake and DirectQuery identity behavior differs.

## DAX
- Use variables (`VAR`/`RETURN`), `DIVIDE`, `SELECTEDVALUE`; prefer
  column filters over whole-table filters in `CALCULATE`; understand filter vs
  row context and context transition; avoid iterating large tables with
  nested iterators.
- Time intelligence needs a contiguous date table; verify sign and unit
  conventions. Calculation groups for repeated time/currency logic.
- Diagnose with Performance Analyzer, DAX Studio / DAX query view and
  Server Timings: favor Storage Engine work, minimize Formula Engine
  callbacks and materialization. Measure before and after; do not claim
  gains without a measured run.

## Power Query / M
- Keep folding steps early; check "View Native Query"; avoid merging on
  non-foldable steps over large data; parameterize sources; use
  dataflows/Lakehouse for shared prep.

## TMDL / PBIP / tooling
- PBIP stores report (PBIR) and semantic model (TMDL) as text for Git.
  Edit TMDL directly or via the Power BI Modeling MCP; validate by loading
  the model; keep changes small and reviewable.
- Fabric Git integration and deployment pipelines for promotion; Tabular
  Editor best-practice rules and BPA for model audits.

## Business-analysis answers
State report/model, filters, period, units, source and refresh time; show the
DAX or query used; separate observed values from inference.

## Sources
- Semantic model guidance: https://learn.microsoft.com/power-bi/guidance/
- Star schema: https://learn.microsoft.com/power-bi/guidance/star-schema
- DAX reference: https://learn.microsoft.com/dax/
- DAX guides (SQLBI): https://www.sqlbi.com/guides/dax/
- Direct Lake: https://learn.microsoft.com/fabric/fundamentals/direct-lake-overview
- TMDL: https://learn.microsoft.com/analysis-services/tmdl/tmdl-overview
- PBIP projects: https://learn.microsoft.com/power-bi/developer/projects/projects-overview
- Power Query folding: https://learn.microsoft.com/power-query/query-folding-basics
- Incremental refresh: https://learn.microsoft.com/power-bi/connect-data/incremental-refresh-overview
- RLS: https://learn.microsoft.com/fabric/security/service-admin-row-level-security
- Fabric docs: https://learn.microsoft.com/fabric/
