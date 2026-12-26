<#
.SYNOPSIS
    Runs the basic network checks from the labs in this repository.

.DESCRIPTION
    Test-NetworkBasics.ps1 automates the first checks I learned in the
    labs: IP configuration, default gateway reachability, DNS
    resolution, ICMP connectivity, and a TCP port test.

    The script only reads information and sends test traffic
    (ping and one TCP connection attempt). It does not change any
    network settings.

.PARAMETER TargetHost
    The host name to test. The default is example.com.

.PARAMETER Port
    The TCP port to test on the target host. The default is 443 (HTTPS).

.EXAMPLE
    .\Test-NetworkBasics.ps1

.EXAMPLE
    .\Test-NetworkBasics.ps1 -TargetHost google.com -Port 443
#>

[CmdletBinding()]
param(
    [string]$TargetHost = "example.com",
    [ValidateRange(1, 65535)]
    [int]$Port = 443
)

function Write-Section {
    param([string]$Title)
    Write-Host ""
    Write-Host "=== $Title ===" -ForegroundColor Cyan
}

# Collect the result of each check for the summary at the end.
$results = [ordered]@{}

Write-Host "Network basics check for $TargetHost (TCP port $Port)" -ForegroundColor Green

# ------------------------------------------------------------------
# 1. IP configuration (Lab 01)
# ------------------------------------------------------------------
Write-Section "1. IP configuration"

try {
    $configs = Get-NetIPConfiguration |
        Where-Object { $_.IPv4Address -and $_.NetAdapter.Status -eq "Up" }

    foreach ($config in $configs) {
        Write-Host "Adapter      : $($config.InterfaceAlias)"
        Write-Host "IPv4 address : $($config.IPv4Address.IPAddress -join ', ')"
        Write-Host "Gateway      : $($config.IPv4DefaultGateway.NextHop -join ', ')"
        Write-Host "DNS servers  : $($config.DNSServer.ServerAddresses -join ', ')"
        Write-Host ""
    }

    $results["IP configuration"] = $configs.Count -gt 0
}
catch {
    Write-Warning "Could not read the IP configuration: $($_.Exception.Message)"
    $results["IP configuration"] = $false
}

# ------------------------------------------------------------------
# 2. Default gateway reachability (Lab 03)
# ------------------------------------------------------------------
Write-Section "2. Default gateway"

$gateway = $configs |
    ForEach-Object { $_.IPv4DefaultGateway.NextHop } |
    Select-Object -First 1

if ($gateway) {
    Write-Host "Pinging the default gateway $gateway ..."
    $gatewayOk = Test-Connection -ComputerName $gateway -Count 2 -Quiet
    $results["Gateway ping"] = $gatewayOk
    Write-Host "Gateway reachable: $gatewayOk"
}
else {
    Write-Warning "No default gateway was found."
    $results["Gateway ping"] = $false
}

# ------------------------------------------------------------------
# 3. DNS resolution (Lab 04)
# ------------------------------------------------------------------
Write-Section "3. DNS resolution"

try {
    $dnsRecords = Resolve-DnsName -Name $TargetHost -Type A -ErrorAction Stop
    $addresses = $dnsRecords | Where-Object { $_.IPAddress } |
        ForEach-Object { $_.IPAddress }
    Write-Host "$TargetHost resolves to: $($addresses -join ', ')"
    $results["DNS resolution"] = $addresses.Count -gt 0
}
catch {
    Write-Warning "DNS resolution failed for $TargetHost : $($_.Exception.Message)"
    $results["DNS resolution"] = $false
}

# ------------------------------------------------------------------
# 4. ICMP connectivity (Lab 02)
# ------------------------------------------------------------------
Write-Section "4. Ping $TargetHost"

$pingOk = Test-Connection -ComputerName $TargetHost -Count 2 -Quiet
$results["Ping target"] = $pingOk
Write-Host "Ping successful: $pingOk"

# ------------------------------------------------------------------
# 5. TCP port test (Lab 06)
# ------------------------------------------------------------------
Write-Section "5. TCP port $Port on $TargetHost"

$tcpOk = Test-NetConnection -ComputerName $TargetHost -Port $Port -InformationLevel Quiet
$results["TCP port $Port"] = $tcpOk
Write-Host "TCP connection successful: $tcpOk"

# ------------------------------------------------------------------
# Summary
# ------------------------------------------------------------------
Write-Section "Summary"

foreach ($check in $results.Keys) {
    $status = if ($results[$check]) { "PASS" } else { "FAIL" }
    $color = if ($results[$check]) { "Green" } else { "Red" }
    Write-Host ("{0,-20} {1}" -f $check, $status) -ForegroundColor $color
}

Write-Host ""
Write-Host "Tip: work from the first FAIL downward, the same way as the"
Write-Host "troubleshooting flow in the README."
