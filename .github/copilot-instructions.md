# CDM configuration guidance

- This repository owns client check configuration, pipeline orchestration and
  integration settings. Reusable Pester checks and the shared runner belong in
  the CDM library.
- Consult [architecture](../docs/architecture.md) for execution mechanics
  and the [check quickstart](../docs/add-maintenance-check.md) for the workflow
  and validation limits. Inspect the nearest check and job before editing.
- Checks must be passive. Treat cloud/API access as read-only unless a
  separately approved task requires otherwise. The optional ADO work-item
  integration writes to ADO and is enabled separately per job.
- Never put credentials or sensitive data in committed YAML, source, fixtures
  or logs. Use secure pipeline variables or local-only environment variables;
  configuration YAML is for non-secret check settings.
- Report exact validation and limitations; do not claim a check is operational
  without verifying its runtime and pipeline behavior.
