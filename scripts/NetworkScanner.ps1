# Network Device Inventory Scanner
# Author: Julio Matos

$Subnet = "192.168.1"
$OutputFile = "C:\WORK\network-device-inventory-scanner\reports\NetworkScan_$(Get-Date -Format 'yyyy-MM-dd_HH-mm').csv"

$Results = @()

Write-Host "Starting network scan..." -ForegroundColor Cyan

1..254 | ForEach-Object {

    $IP = "$Subnet.$_"

    Write-Host "Scanning $IP" -ForegroundColor Yellow

    if (Test-Connection -ComputerName $IP -Count 1 -Quiet) {

        try {
            $Hostname = [System.Net.Dns]::GetHostEntry($IP).HostName
        }
        catch {
            $Hostname = "Unknown"
        }

        $Device = [PSCustomObject]@{
            IPAddress = $IP
            Hostname  = $Hostname
            Status    = "Online"
        }

        $Results += $Device

        Write-Host "$IP is ONLINE - $Hostname" -ForegroundColor Green
    }
}

$Results | Export-Csv -Path $OutputFile -NoTypeInformation

Write-Host ""
Write-Host "Scan completed!" -ForegroundColor Cyan
Write-Host "Report saved to: $OutputFile" -ForegroundColor Green