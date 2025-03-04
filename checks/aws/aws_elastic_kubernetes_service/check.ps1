<#
    This is the CDM check
    The validation could be directly in this file or via a testing framwework such as Pester - https://pester.dev/
#>

# extending parent configuration
$parentConfiguration.Add('awsAccessKeyId', $env:AWS_ACCESS_KEY_ID)
$parentConfiguration.Add('awsSecretAccessKey', $env:AWS_SECRET_ACCESS_KEY)

# dot source cdm library check.ps1
. ("{0}/{1}/{2}" -f $parentConfiguration.cdmLibraryDirectory, $parentConfiguration.cdmChecksDirectory, "@check.ps1")
