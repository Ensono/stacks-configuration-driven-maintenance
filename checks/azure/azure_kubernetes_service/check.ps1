<#
    This is the CDM check
    The validation could be directly in this file or via a testing framwework such as Pester - https://pester.dev/
#>

# pester filename
if (Test-Path -Path ("{0}/{1}" -f $checkDirectory , "pester.ps1")) {
    $script:pesterFile = ("{0}/{1}" -f $checkDirectory , "pester.ps1")
} else {
    $script:pesterFile = ("{0}/{1}/{2}/{3}" -f $env:CDM_LIBRARY_DIRECTORY, $checkDirectory, $env:PESTER_VARIANT_NAME, "pester.ps1")
}

if (Test-Path -Path $pesterFile) {
    Write-Information -MessageData ("Running Pester from '{0}'" -f $pesterFile)
} else {
    throw ("Pester filename '{0}' cannot be found" -f $pesterFile)
}

# installing dependencies
Install-PowerShellModules -moduleNames ("Pester")

# configuration available in the discovery and run phases of Pester
$parentConfiguration.Add('armTenantId', $env:ARM_TENANT_ID)
$parentConfiguration.Add('armSubscriptionId', $env:ARM_SUBSCRIPTION_ID)
$parentConfiguration.Add('armClientId', $env:ARM_CLIENT_ID)
$parentConfiguration.Add('armClientSecret', $env:ARM_CLIENT_SECRET)

$script:pesterContainer = New-PesterContainer -Path $pesterFile -Data @{
    parentConfiguration = $parentConfiguration
}

# Pester configuration - https://pester.dev/docs/usage/configuration
$script:pesterConfiguration = [PesterConfiguration] @{
    Run = @{
        Container = $pesterContainer
    }
    Output = @{
        Verbosity = 'Detailed'
    }
    TestResult = @{
        Enabled      = $true
        OutputFormat = "NUnitXml"
        OutputPath   = ("{0}/{1}" -f $PSScriptRoot, ("{0}_{1}_results.xml" -f "cdm", "check"))
    }
}

Invoke-Pester -Configuration $pesterConfiguration
