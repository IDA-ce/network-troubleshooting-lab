
# Gateway Connectivity Troubleshooting

## Objective

Investigate connectivity issues between a Windows system and its default gateway and determine whether a VPN connection affects local network communication.

## Expected vs Actual

**Expected:** The default gateway would respond to ping requests, since it is on the local network, and DNS lookups would succeed through both the local and public DNS servers.

**Actual:** While the VPN was connected, gateway pings returned `General failure` and DNS queries to both servers timed out — even though the gateway MAC address was present in the ARP table. After disconnecting the VPN, the same tests succeeded immediately, with an average gateway latency of 3 ms and 0% packet loss.

## Initial Problem

The system was unable to communicate with its default gateway while a VPN connection was active.

The following issues were observed:

- Ping requests returned `General failure`.
- DNS queries to the local DNS server timed out.
- DNS queries to a public DNS server timed out.

## Diagnostic Commands

### Network Configuration

- `ipconfig /all`
- `route print -4`
- `arp -a`

### PowerShell Diagnostics

- `Get-NetAdapter`
- `Get-NetIPConfiguration`
- `Get-NetIPInterface -AddressFamily IPv4`
- `Get-NetNeighbor -InterfaceAlias "Wi-Fi"`
- `Get-NetAdapterStatistics -Name "Wi-Fi"`

### Connectivity Tests

- `ping <default-gateway>`
- `Test-NetConnection <default-gateway> -Port 53`
- `nslookup google.com <local-dns-server>`
- `nslookup google.com 8.8.8.8`

Note: Replace the placeholders with the appropriate gateway and DNS server addresses when reproducing the tests.

## Initial Observations

- Both the Wi-Fi and VPN interfaces were active.
- The VPN interface had a lower interface metric than the Wi-Fi interface.
- The gateway MAC address was successfully resolved through ARP.
- Gateway connectivity tests failed while the VPN was connected.
- DNS queries to both local and public DNS servers timed out.

## Troubleshooting Procedure

The VPN connection was temporarily disconnected without changing the Wi-Fi configuration.

The same connectivity tests were performed again to compare the results.

## Results After Disconnecting the VPN

| Test | Result |
|---|---|
| Gateway Ping | Successful |
| Local DNS Lookup | Successful |
| Public DNS Lookup | Successful |

The gateway responded to all four ICMP echo requests.

| Metric | Result |
|---|---:|
| Minimum Latency | 3 ms |
| Maximum Latency | 5 ms |
| Average Latency | 3 ms |
| Packet Loss | 0% |

Both local and public DNS servers successfully resolved the requested domain name.

## Analysis

- The ARP table contained a valid gateway MAC address before disconnecting the VPN.
- Gateway Ping requests returned `General failure` while the VPN was active.
- DNS queries to the local and public DNS servers timed out during the initial tests.
- After disconnecting the VPN, gateway communication and DNS resolution worked successfully.
- The comparison suggests that the VPN connection was associated with the observed connectivity issues.

The exact VPN feature or routing mechanism responsible for the issue was not independently identified.

## What I Learned

A VPN connection can affect local network communication, not just internet traffic, because it adds its own interface and routes with its own interface metric. Comparing the same tests with and without the VPN — changing only one variable — was what isolated the cause. A valid ARP entry also does not guarantee that traffic will actually flow.

## Next Question

Which exact VPN feature or routing mechanism caused the failure, and how do the routing table and interface metrics look before and after disconnecting?

## Conclusion

The troubleshooting process identified the VPN connection as the likely cause of the observed local network connectivity and DNS issues.

Disconnecting the VPN restored successful communication with the default gateway and DNS servers.

This exercise demonstrated the importance of examining network interfaces, routing tables, ARP entries, and DNS behavior when diagnosing network connectivity problems.

## Tools

- Windows Command Prompt
- Windows PowerShell 5.1
- Ping
- ARP
- NSLookup
- Test-NetConnection
- Get-NetRoute
- Get-NetAdapter
- Get-NetIPConfiguration
- Get-NetNeighbor
