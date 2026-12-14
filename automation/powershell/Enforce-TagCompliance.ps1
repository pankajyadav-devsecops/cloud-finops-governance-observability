<#
.SYNOPSIS
    Audits Azure Resource Groups for mandatory FinOps governance tags.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string[]]$RequiredTags = @("Environment", "Owner", "CostCenter"),

    [Parameter(Mandatory = $false)]
    [string]$ReportPath = ".\tag-compliance-report.csv"
)

$findings = @()
foreach ($rg in Get-AzResourceGroup) {
    $missing = @()
    foreach ($tag in $RequiredTags) {
        if (-not $rg.Tags -or -not $rg.Tags.ContainsKey($tag) -or [string]::IsNullOrWhiteSpace($rg.Tags[$tag])) {
            $missing += $tag
        }
    }

    if ($missing.Count -gt 0) {
        $findings += [PSCustomObject]@{
            ResourceGroup = $rg.ResourceGroupName
            Location      = $rg.Location
            MissingTags   = ($missing -join ", ")
        }
    }
}

$findings | Export-Csv -Path $ReportPath -NoTypeInformation
$findings | Format-Table -AutoSize
Write-Output "Non-compliant resource groups: $($findings.Count)"
