<#
.SYNOPSIS
    Discovers unattached Managed Disks, unassociated Public IPs, and detached NICs.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$SubscriptionId,

    [Parameter(Mandatory = $false)]
    [string]$ExportPath = ".\orphaned-resources.csv"
)

Set-AzContext -SubscriptionId $SubscriptionId | Out-Null

$orphans = @()

$unattachedDisks = Get-AzDisk | Where-Object { $null -eq $_.ManagedBy -and $_.DiskState -eq "Unattached" }
foreach ($disk in $unattachedDisks) {
    $orphans += [PSCustomObject]@{
        ResourceType  = "Microsoft.Compute/disks"
        Name          = $disk.Name
        ResourceGroup = $disk.ResourceGroupName
        Location      = $disk.Location
        Detail        = "$($disk.DiskSizeGB) GB ($($disk.Sku.Name))"
    }
}

$unusedPips = Get-AzPublicIpAddress | Where-Object { $null -eq $_.IpConfiguration }
foreach ($pip in $unusedPips) {
    $orphans += [PSCustomObject]@{
        ResourceType  = "Microsoft.Network/publicIPAddresses"
        Name          = $pip.Name
        ResourceGroup = $pip.ResourceGroupName
        Location      = $pip.Location
        Detail        = "SKU: $($pip.Sku.Name)"
    }
}

$idleNics = Get-AzNetworkInterface | Where-Object { $null -eq $_.VirtualMachine -and $null -eq $_.PrivateEndpoint }
foreach ($nic in $idleNics) {
    $orphans += [PSCustomObject]@{
        ResourceType  = "Microsoft.Network/networkInterfaces"
        Name          = $nic.Name
        ResourceGroup = $nic.ResourceGroupName
        Location      = $nic.Location
        Detail        = "Detached NIC"
    }
}

$orphans | Export-Csv -Path $ExportPath -NoTypeInformation
$orphans | Format-Table -AutoSize
Write-Output "Total orphaned resources discovered: $($orphans.Count)"
