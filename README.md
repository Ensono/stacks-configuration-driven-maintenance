# Configuration-driven Maintenance (CDM)
The primary goal of Checks and Tasks CDM framework is to schedule and automate manual **checks** _(passive: does not affect the target resource state)_ often performed by internal operations teams, managed services and SRE enabled organisations, and **tasks** _(active: affects the target resource state)_ which are focused on reducing cloud spend.

## Table of Contents
- [Pipeline](#pipeline)
- [Configuration](#configuration)
- [Checks](#checks)
- [Tasks](#tasks)
- [Integrations](#integrations)
    - [Azure DevOps](#azure-devops)
- [Local development with both repositories](#local-development-with-both-repositories)
- [Orientation](#orientation)
- [Repository Structure](#repository-structure)
- [CDM Library](#cdm-library)


## Pipeline
The Azure DevOps (ADO) multi-stage yaml pipeline orchestrates the running of the checks. Depenencies and conditions can be created between Stages, Jobs, and Steps. Without Stage and Job dependecies the checks run in parrallel across available ADO agents, this can substantially reduce the time it takes to run all checks and is the preferred approach.

The pipline can be triggered in a couple of ways:
- Scheduled
- Maually

### Orchestrator
- **Stages**: Represents one or more environments _(for example: NONPROD, PRE-PROD and PROD)_
- **Job**: Represents a single check or task to perform
- **Steps**: Individual actions to perform within a job _(for example: running the check and publishing the results)_

### Check Results
Results from the checks are published to the pipeline using the industry standard format `NUnitXml`, making them easily available to view when investigating faiures or for reporting purposes.

### Statuses
The pipeline has three statuses:
- **Succeeded**: All checks passed
- **Partially Succeeded**: One or more checks were skipped
- **Failed**: One or more checks failed

### On Failure
If one or more checks fail, the pipeline will fail. Different actions happen if a check fails to the pipelien failing.

- **Check**: Optionally create an Azure DevOps work item (see [Azure DevOps](#azure-devops) integration below)
- **Pipeline**: The checked-in example does not implement Slack notification.

<br/>

## Configuration
The pipeline, checks and tasks are driven by configuration as code which reduces the implementation complexity and increases flexibility.

The check runtime configuration is comprised of two elements:

- **Check configuration**: Non-sensitive, static and specific to the check. The YAML file is commited into the repository
    - target resources
    - check thresholds
- **Pipeline configuration**: Sensitive, dynamic and common. These values are set in pipeline environment variables
    - pipeline values
    - credentials

<br/>

## Checks
Checks target a particular platform or cloud resource to assert specific configuration or state. Checks support variants which allows for passing in different configuration but using the same check reducing code duplication.

Folder: `checks/[check name]/[(OPTIONAL) check variant name]`

<br/>

## Tasks
Tasks target a particular cloud resource to affect a desired temporary change which is usually focused around cost saving by stopping and starting, or scaling down and up the target cloud resource, 

Folder: `tasks/[tasks name]`

<br/>

## Integrations
CDM supports external integrations for post-processing actions.

Folder: `integration/[type]`

### Azure DevOps
Azure DevOps (ADO) supports the following actions:
- CreateWorkitem

Folder: `integration/ado/[organisation name]_[project name]`

## Local development with both repositories

For check development, clone this repository and the
[CDM library](https://github.com/Ensono/stacks-cdm-library) as sibling
directories, then open their common parent folder as one VS Code workspace:

```text
cdm-workspace/
├── stacks-configuration-driven-maintenance/
└── stacks-cdm-library/
```

Git and access to both repositories are needed to clone them. You can also open
this repository on its own. The paired workspace makes it easier to follow
client configuration and pipeline wiring alongside shared check implementation.

Choose the appropriate repository, inspect a similar check, make the required
changes and validate locally before relying on the pipeline. See the
[check quickstart](docs/add-maintenance-check.md) for the workflow and
validation details.

[`envvars.ps1`](envvars.ps1) is an existing local environment starting point,
not a ready-to-run setup: it contains placeholders, uses a Windows time zone,
and unconditionally loads `envvars_sensative.ps1`. The latter is git-ignored
and intended for local sensitive variables. The helper assigns
`CDM_LIBRARY_DIRECTORY` a placeholder; set it to the local library clone after
loading the helper and review the other values before running a check. Its
library tag differs from the pipeline's pinned ref; check the pipeline
configuration when aligning versions.

## Orientation

- [Architecture and execution flow](docs/architecture.md)
- [Add a maintenance check](docs/add-maintenance-check.md)
- [Library runner orientation](https://github.com/Ensono/stacks-cdm-library/blob/main/docs/runner-architecture.md)
- Agent skills: [configure a client check](.github/skills/configure-client-check/SKILL.md) and [onboard a maintenance check](.github/skills/onboard-maintenance-check/SKILL.md)

## Repository Structure
```
├───build
│   ├───ado
│   │   ├───pipelines
│   │   │   └───checks
│   │   │       └───stacks
│   │   │           └───templates
│   │   │               └───variables
│   │   └───templates
│   │       ├───pipeline
│   │       │   └───tasks
│   │       └───variables
│   └───taskctl
├───checks
│   ├───aws
│   │   └───aws_elastic_kubernetes_service
│   ├───azure
│   │   ├───azure_application_gateway
│   │   ├───azure_devops
│   │   └───azure_kubernetes_service
│   ├───digicert
│   ├───github
│   │   └───[check variant name]
│   └───terraform
└───integrations
    └───ado
        └───[organisation name]
            └───[project name]
```

## CDM Library
The CDM Library acts a single centrally managed code repository which is integrated into the runtime code via the pipeline. This enables the CDM framework checks and tasks to scale across multiple clients.

The CDM Library can be found in the public [Stacks CDM Library repository](https://github.com/Ensono/stacks-cdm-library).
