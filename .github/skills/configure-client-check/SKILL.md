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
3. Configure and register the client check using the quickstart and current
   repository patterns. Check its inputs, paths, variants and stage mappings.
4. Verify the pinned library ref contains the required implementation; report
   an unavailable or unpublished companion change as a blocker.
5. Validate using the quickstart's guidance and repository safety
   instructions. Report anything that could not be verified.

## Completion

Summarize changes, required library or pin updates, exact validation and
results, and any runtime, pipeline or integration behavior not verified.
