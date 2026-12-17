# Add a maintenance check

Use this guide with the [architecture](architecture.md) and the
[paired-workspace setup](../README.md#local-development-with-both-repositories).
The [library runner orientation](https://github.com/Ensono/stacks-cdm-library/blob/main/docs/runner-architecture.md)
describes the reusable execution contract.

## Choose where to change

| Change | Repository |
| --- | --- |
| Reusable Pester assertions, shared runner or helper | CDM library |
| Client targets, thresholds, stage or job wiring, variables | Configuration repository |
| New reusable check and its client registration | Both |
| Client-specific Pester override | Configuration repository; `pester.ps1` takes precedence over the library variant |
| ADO integration implementation / client settings | Library / configuration repository, respectively |

Keep the two repositories' changes and reviews separate. If the client needs
a new library implementation, publish a library ref containing it before
pointing the pipeline at that ref.

## Walk through an existing check

Use [AKS](../checks/azure/azure_kubernetes_service/) as a starting point:
inspect its `check.ps1`, `configuration.yml` and
`ado_pipeline_variables.yml`, its `nonprod` and `prod` jobs in the
[pipeline](../build/ado/pipelines/checks/stacks/pipeline.yml), and the
[library AKS Pester check](https://github.com/Ensono/stacks-cdm-library/blob/main/checks/azure/azure_kubernetes_service/compliance/pester.ps1).
Compare other checks if their structure is closer to the desired behavior.
Do not copy real target identifiers or credentials into examples.

1. **Define the contract.** Decide what to assert, which stages and targets
   apply, required non-secret configuration and environment inputs, and
   whether an existing library check already supports the behavior. Checks
   must be read-only; keep secrets in secure pipeline variables or local-only
   environment variables.
2. **Implement reusable behavior if needed.** In the library, follow the
   nearest check's `<check name>/<check variant>/pester.ps1` layout. Accept
   `parentConfiguration`, load required dependencies, discover the appropriate
   configuration and targets, and produce useful Pester assertions without
   exposing secrets. Ensure the library ref used by the client contains the
   implementation.
3. **Configure the client.** Under `checks/<check name>/`, add or adapt
   `check.ps1`, `configuration.yml` and `ado_pipeline_variables.yml`. Map
   required environment inputs into `parentConfiguration` and invoke the
   shared Pester entry point, following the existing example. Set
   `check_variant_name` to the intended library variant and configure
   `skip_until` using the pipeline's date format and time zone.
4. **Register the job.** Add a job to each intended stage in the pipeline,
   with the matching `checkName`, appropriate variable groups and
   `cdmVariables` mappings. Stage names must match the configuration's
   targets. If using `configurationVariantName`, put that variant's
   `configuration.yml` and `ado_pipeline_variables.yml` beneath the
   corresponding variant path; it is distinct from the library check variant.
   Configure ADO work-item integration only when explicitly required and
   authorized; it can write to ADO.
5. **Validate and report.** Review paths, variants, stage names, environment
   mappings and the pinned ref. Run `taskctl lint` from this repository's root
   if taskctl and Docker are available. There is no library-wide test command.
   Individual checks may need additional tools, modules, credentials and
   access; AKS execution requires an authorized Azure target and is not a
   default local validation step. In an approved environment, verify the
   pipeline runs the intended check, publishes NUnit results, and reports
   failures as expected. Verify any explicitly enabled integration separately.
   State exactly what ran and what could not be verified.

## Completion checklist

- [ ] Correct repositories and closest examples identified.
- [ ] Configuration, check variant, stage targets and environment mappings agree.
- [ ] Library ref includes any required companion change.
- [ ] Secrets and real sensitive data are absent from changes and logs.
- [ ] Available validation completed; runtime and pipeline limitations reported.
