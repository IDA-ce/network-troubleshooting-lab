**# Gateway Connectivity Troubleshooting**



**## Objective**



**Investigate connectivity issues between a Windows system and its default gateway, and identify whether a VPN connection affects local network communication.**



**## Initial Problem**



**The system was unable to communicate with its default gateway while the VPN connection was active.**



**The following errors were observed:**



**- Ping returned `General failure`.**

**- DNS queries to the local DNS server timed out.**

**- DNS queries to a public DNS server timed out.**



**## Diagnostic Commands**



**```powershell**

**Get-NetAdapter**

**Get-NetIPConfiguration**

**Get-NetRoute -AddressFamily IPv4 -DestinationPrefix "0.0.0.0/0"**

**Get-NetNeighbor -InterfaceAlias "Wi-Fi"**

**Get-NetIPInterface -AddressFamily IPv4**

**```**



**Connectivity tests:**



**```cmd**

**ping <default-gateway>**

**```**



**```powershell**

**Test-NetConnection <default-gateway> -Port 53**

**nslookup google.com <local-dns-server>**

**nslookup google.com 8.8.8.8**

**```**



**## Initial Observations**



**- Both the Wi-Fi interface and VPN interface were active.**

**- The VPN interface had a lower interface metric than the Wi-Fi interface.**

**- The gateway MAC address was resolved through ARP.**

**- Gateway connectivity tests failed while the VPN was connected.**

**- DNS queries timed out during the initial tests.**



**## Troubleshooting Procedure**



**The VPN connection was temporarily disconnected without changing the Wi-Fi configuration.**



**The same connectivity tests were performed again.**



**## Results After Disconnecting the VPN**



**| Test | Result |**

**|---|---|**

**| Gateway Ping | Successful |**

**| Local DNS Lookup | Successful |**

**| Public DNS Lookup | Successful |**



**The gateway responded with an average latency of 3 ms and 0% packet loss.**



**Both DNS servers successfully resolved the requested domain name.**



**## Analysis**



**The comparison between the two test conditions indicates that the VPN connection was strongly associated with the observed connectivity issues.**



**After disconnecting the VPN, local gateway communication and DNS resolution worked successfully.**



**The exact VPN feature or routing mechanism responsible for the issue was not independently identified.**



**## Conclusion**



**The investigation identified the VPN connection as the likely cause of the observed local network connectivity and DNS issues.**



**Disconnecting the VPN restored successful communication with the default gateway and DNS servers.**



**This troubleshooting exercise demonstrated the importance of examining network interfaces, routing information, ARP entries, and DNS behavior when diagnosing connectivity problems.**



**## Tools**



**- Windows Command Prompt**

**- Windows PowerShell**

**- Ping**

**- ARP**

**- NSLookup**

**- Test-NetConnection**

**- Get-NetRoute**

**- Get-NetAdapter**



