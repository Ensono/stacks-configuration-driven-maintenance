<#
    This is the CDM check
    The validation could be directly in this file or via a testing framwework such as Pester - https://pester.dev/
#>

# extending parent configuration
$parentConfiguration.Add('armTenantId', $env:ARM_TENANT_ID)
$parentConfiguration.Add('armSubscriptionId', $env:ARM_SUBSCRIPTION_ID)
$parentConfiguration.Add('armClientId', $env:ARM_CLIENT_ID)
$parentConfiguration.Add('armClientSecret', $env:ARM_CLIENT_SECRET)

# dot source cdm library check.ps1
. ("{0}/{1}/{2}" -f $parentConfiguration.cdmLibraryDirectory, $parentConfiguration.cdmChecksDirectory, "@check.ps1")
