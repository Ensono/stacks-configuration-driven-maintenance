# CDM architecture and execution flow

CDM separates reusable check implementation from client-specific orchestration:

- This repository owns check configuration, pipeline stages/jobs, environment
  mappings and integration settings.
- The [CDM library](https://github.com/Ensono/stacks-cdm-library) owns the
  shared runner, Pester implementations, common functions and integration
  implementation. Its
  [runner orientation](https://github.com/Ensono/stacks-cdm-library/blob/main/docs/runner-architecture.md)
  explains the library side.

For a change walkthrough, see [Add a maintenance check](add-maintenance-check.md).

## From pipeline to result

1. The example [pipeline](../build/ado/pipelines/checks/stacks/pipeline.yml)
   can be run manually and is scheduled on weekdays at 07:00 UTC on `main`.
   Its build stage runs `taskctl lint`, clones the library at the ref in
   [common pipeline variables](../build/ado/templates/variables/common_pipeline_variables.yml)
   and publishes it as an artifact.
2. Configured stages contain jobs. Each check job downloads that artifact,
   selects its check and optional configuration variant, loads the associated
   `ado_pipeline_variables.yml`, and maps check-specific environment inputs.
   Stages and jobs can have dependencies and conditions.
3. The job runs the library's `checks/Invoke-CDMCheck.ps1` with this repository
   as its working directory. The [library runner orientation](https://github.com/Ensono/stacks-cdm-library/blob/main/docs/runner-architecture.md)
   describes configuration selection, check execution and NUnit output.
   The pipeline publishes matching XML on success or failure; a skipped check
   may not produce a result file.
4. A job can also include a failed-condition ADO work-item task if
   `ADOVariables` is supplied. This is a separate write-capable integration,
   not part of a passive check. The example jobs currently leave that field
   empty, and the sample parent mappings are placeholders; ticket creation is
   therefore not enabled by the checked-in jobs. Do not assume Slack
   notification is implemented by this example.

## AKS example

Follow the [AKS client files](../checks/azure/azure_kubernetes_service/):
`configuration.yml` defines stage-specific targets and thresholds,
`ado_pipeline_variables.yml` sets the skip date and `compliance` check
variant, and `check.ps1` passes Azure environment inputs to the library.
The `nonprod` and `prod` AKS jobs in the pipeline map the inputs and select
the check. The corresponding library Pester implementation discovers targets
for the current stage and checks cluster state and version.

This is a structural example, not a local execution instruction: running it
requires Azure credentials, appropriate access and an approved target.
