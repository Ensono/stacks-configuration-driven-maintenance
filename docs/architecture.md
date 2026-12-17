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
   as its working directory. The runner resolves the client check script and
   configuration, checks the skip date, builds `parentConfiguration`, and
   invokes the client script.
4. A client script typically adds its required environment inputs and calls
   the library's `checks/@check.ps1`. That entry point prefers a client-side
   `pester.ps1`; otherwise it selects a library Pester file using
   `check_variant_name`. It passes `parentConfiguration` to Pester, writes
   NUnit XML under the client check directory, and fails the task if the run
   does not pass. The pipeline publishes matching XML on success or failure.
5. A job can also include a failed-condition ADO work-item task if
   `ADOVariables` is supplied. This is a separate write-capable integration,
   not part of a passive check. The example jobs currently leave that field
   empty, and the sample parent mappings are placeholders; ticket creation is
   therefore not enabled by the checked-in jobs. Do not assume Slack
   notification is implemented by this example.

`configurationVariantName` chooses the client configuration and variable
template; `check_variant_name` chooses a library implementation. A skipped
check does not run Pester, so it may not produce a result file. Inspect the
actual job and published results rather than assuming a check ran.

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
