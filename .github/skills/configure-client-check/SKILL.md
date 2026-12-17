---
name: configure-client-check
description: Register or configure a CDM maintenance check in the client configuration and pipeline. Use when wiring an existing library check, variants, targets, variables, or stage jobs.
---

# Configure a client check

## Inputs

Identify the check, intended stages and targets, configuration and check
variants, required non-secret settings and secure inputs, and available
validation. Ask for missing behavioral or access decisions.

## Workflow

1. Read the [check quickstart](../../../docs/add-maintenance-check.md) and
   [architecture](../../../docs/architecture.md). Inspect the nearest current
   check files, variable template and pipeline job, plus the relevant library
   implementation when available. The
   [AKS client files](../../../checks/azure/azure_kubernetes_service/) are an
   example.
2. State intended files and validation. Determine whether the library needs a
   companion change; do not duplicate reusable assertions in client wiring.
3. Add or update the client check script, non-secret YAML, variable template
   and stage jobs as needed. Keep check names, stage targets, environment
   mappings, skip settings and paths consistent. Distinguish the client
   configuration variant from the library check variant.
4. Verify that the pipeline's pinned library ref contains the required
   implementation. If unavailable or not yet published, report the blocker
   rather than assuming a sibling checkout is used. Use secure variables for
   secrets; do not enable the write-capable ADO integration without explicit
   authorization.
5. Check paths and configuration consistency, and run `taskctl lint` from
   this repository if taskctl and Docker are available. Runtime checks may
   require external tools, credentials and approved target access; do not run
   against live resources by default.

## Completion

Summarize changes, required library or pin updates, exact validation and
results, and any runtime, pipeline or integration behavior not verified.
