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
$env:CDM_LIBRARY_REPOSITORY_TAG = "0.1.0"
$env:CDM_LIBRARY_DIRECTORY = "TBC" # path to the local CDM Library code


<#f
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
    checks/[check name]/pipeline_variables.yml
    checks/[check name]/[check variant name]/pipeline_variables.yml
#>
$env:SKIP_UNTIL = "01/01/1974 00:40"


<#
    Stage and job pipeline variables:
#>
$env:STAGE_NAME = "nonprod"
$env:STAGE_DISPLAY_NAME = "NonProd"

$env:CHECK_DISPLAY_NAME = "Azure Application Gateway"
$env:CHECK_NAME = "azure/azure_application_gateway"
$env:CHECK_VARIANT_NAME = ""

$env:PESTER_VARIANT_NAME = "sre"


<#
    Sensative variables dot sourced from:
    envvars_sensative.ps1

    DO NOT COMMIT THIS FILE TO SOURCE CONTROL
#>
. ./envvars_sensative.ps1
