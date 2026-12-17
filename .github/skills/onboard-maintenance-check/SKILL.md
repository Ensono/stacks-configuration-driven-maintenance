---
name: onboard-maintenance-check
description: Guide or implement an end-to-end CDM maintenance check across the configuration repository and shared library. Use when onboarding a check that may require changes in both repositories.
---

# Onboard a maintenance check

## Inputs

Establish the desired check and assertions, stages and targets, configuration
and environment inputs, whether an existing library check can be reused, and
the requested scope and validation environment. Ask when a missing decision
would change the behavior or require access.

## Workflow

1. Read the [check quickstart](../../../docs/add-maintenance-check.md) and
   [architecture](../../../docs/architecture.md). Inspect the nearest client
   check, pipeline job and library implementation; use the AKS example in the
   quickstart if appropriate. If the library is not available, report what
   cannot be verified instead of inventing its contract.
2. Separate the work into reusable library behavior and client configuration
   and pipeline wiring. State intended files, sequence and validation before
   editing. Respect the engineer's requested scope; do not create commits or
   pull requests unless asked.
3. Implement or guide each requested part using the quickstart, current
   repository patterns and safety instructions. Clearly identify any
   companion changes that remain.
4. Keep library and configuration changes in their respective repositories
   and describe separate commits or PRs when relevant. Verify that the
   pipeline's pinned library ref contains the required implementation before
   claiming the client can use it; an unpublished local change is not enough.
5. Validate the combined change using the quickstart's guidance. Verify results
   and failure behavior when access permits, and report any limitations.

## Completion

Report changes and follow-ups per repository, library ref and publication
dependencies, exact validation performed and results, and anything not
verified. Do not claim the check is operational without runtime and pipeline
evidence.
