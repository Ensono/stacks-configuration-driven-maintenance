# CDM configuration guidance

- This repository owns client check configuration, pipeline orchestration and
  integration settings. Reusable Pester checks and the shared runner belong in
  the CDM library.
- Start with [architecture](../docs/architecture.md) and the
  [check quickstart](../docs/add-maintenance-check.md). Inspect the nearest
  current check and pipeline job before editing; AKS is the paired example.
- Keep check names, configuration variants, variable templates, stage names,
  environment mappings and the pinned library ref consistent. A local
  sibling clone is not automatically used by the pipeline.
- Checks must be passive. Treat cloud/API access as read-only unless a
  separately approved task requires otherwise. The optional ADO work-item
  integration writes to ADO and is enabled separately per job.
- Never put credentials or sensitive data in committed YAML, source, fixtures
  or logs. Use secure pipeline variables or local-only environment variables;
  configuration YAML is for non-secret check settings.
- `taskctl lint` in the repository root runs YAML linting via Docker. Individual
  checks may need external tools, modules, credentials and target access.
  Report exact validation and limitations; do not claim a check is operational
  without verifying its runtime and pipeline behavior.
