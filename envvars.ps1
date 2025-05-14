Push-Location -Path $PSScriptRoot

<#
    Static pipeline variables:
    build/ado/pipelines/checks/[client]/templates/variables\pipeline_variables.yml
#>
$env:CLIENT_NAME = "Stacks"


<#
    Static comon pipeline variables:
    # build/ado/templates/variables/common_pipeline_variables.yml
#>
$env:CDM_DATE_FORMAT = "dd/MM/yyyy HH:mm"
$env:CDM_DATE_TIMEZONE = "GMT Standard Time" # Windows

$env:CDM_CHECKS_DIRECTORY = "checks"
$env:CDM_INTEGRATIONS_DIRECTORY = "integrations"

$env:CDM_LIBRARY_REPOSITORY = "https://github.com/Ensono/stacks-cdm-library"
$env:CDM_LIBRARY_REPOSITORY_TAG = "tags/0.1.1"
$env:CDM_LIBRARY_DIRECTORY = "TBC" # path to the local clone CDM Library code

<#
    Static ADO integration pipeline variables:
    integration/ado/[organisation]/[project]/ado_pipeline_variables.yml
#>
$env:ADO_ORGANISATION_NAME = "ensonodigitaluk"
$env:ADO_PROJECT_NAME = "sre"
$env:ADO_ACTION = "CreateWorkItem"

$env:ADO_SYSTEM_COLLECTION_URI = "https://dev.azure.com/ensonodigitaluk/"
$env:ADO_SYSTEM_PROJECT_NAME = "sre"

$env:ADO_BUILD_ID = "TBC"
$env:ADO_BUILD_NUMBER = "TBC"
$env:JOB_ID = "TBC"


<#
    Static check variables:
    checks/[check name]/ado_pipeline_variables.yml
    checks/[check name]/[configuration variant name]/ado_pipeline_variables.yml
#>
$env:SKIP_UNTIL = "01/01/1974 00:00"


<#
    Stage and job pipeline variables:
#>
$env:STAGE_NAME = "nonprod"
$env:STAGE_DISPLAY_NAME = "DEV East US 2"

$env:CHECK_DISPLAY_NAME = "Terraform"
$env:CHECK_NAME = "terraform"
$env:CHECK_VARIANT_NAME = "compliance"
$env:CONFIGURATION_VARIANT_NAME = ""

<#
    Sensative variables dot sourced from:
    envvars_sensative.ps1

    Examples...
    Cloud
    Azure:
    $env:ARM_TENANT_ID
    $env:ARM_SUBSCRIPTION_ID
    $env:ARM_CLIENT_ID
    $env:ARM_CLIENT_SECRET

    AWS:
    $env:AWS_ACCESS_KEY_ID
    $env:AWS_SECRET_ACCESS_KEY

    Checks
    GitHub:
    $env:GITHUB_TOKEN

    Digicert:
    $env:DIGICERT_ORGANISATION_ID
    $env:DIGICERT_API_KEY

    Integrations
    ADO:
    $env:ADO_ACCESS_TOKEN

    DO NOT COMMIT THIS FILE TO SOURCE CONTROL
#>
. ./envvars_sensative.ps1


<#
    Taskctl
#>
# taskctl lint:yaml
