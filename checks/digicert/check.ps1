<#
    This is the CDM check
    The validation could be directly in this file or via a testing framwework such as Pester - https://pester.dev/
#>

# extending parent configuration
$parentConfiguration.Add('digicertAPIkey', $env:DIGICERT_API_KEY)
$parentConfiguration.Add('digicertOrganisationId', $env:DIGICERT_ORGANISATION_ID)

# dot source cdm library check.ps1
. ("{0}/{1}/{2}" -f $parentConfiguration.cdmLibraryDirectory, $parentConfiguration.cdmChecksDirectory, "@check.ps1")
