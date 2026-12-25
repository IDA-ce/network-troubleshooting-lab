# Network Troubleshooting Lab

**Practical networking experiments and troubleshooting exercises using Windows tools.**

A hands-on project focused on understanding network configurations, testing connectivity, and investigating common networking issues.

---

## About

This repository contains practical networking exercises performed on Windows 11 using Command Prompt and PowerShell.

Each lab explores a specific networking concept through hands-on testing, command execution, observations, and technical analysis.

## Labs

### 01. Network Interface Configuration

Examining network adapters, IPv4 addressing, subnet masks, default gateways, and DNS configuration.

[View Lab →](commands/ip-configuration.md)

### 02. Network Connectivity Testing

Testing local and external connectivity using ICMP and the `ping` command.

[View Lab →](commands/connectivity-test.md)

### 03. Gateway Connectivity Troubleshooting

Investigating gateway communication, DNS timeouts, routing behavior, and the impact of a VPN connection on local network connectivity.

[View Lab →](commands/gateway-troubleshooting.md)

### 04. DNS Lookup and Name Resolution

Exploring DNS resolution, comparing DNS servers, inspecting the Windows DNS Client Cache, and testing cache management.

[View Lab →](commands/dns-lookup.md)

### 05. Traceroute and Network Path Analysis

Examining network paths, router hops, response times, and intermediate routing behavior using `tracert`.

[View Lab →](commands/traceroute-analysis.md)

### 06. TCP Port Connectivity and Service Testing

Testing TCP connections, examining listening ports and established connections, and identifying processes associated with network activity.

[View Lab →](commands/port-connectivity.md)

---

## Skills Demonstrated

| Skill | Lab |
|---|---|
| IPv4 addressing, DHCP, and subnet masks | [01. Network Interface Configuration](commands/ip-configuration.md) |
| ICMP connectivity testing | [02. Network Connectivity Testing](commands/connectivity-test.md) |
| Gateway, ARP, routing, and VPN impact | [03. Gateway Connectivity Troubleshooting](commands/gateway-troubleshooting.md) |
| DNS resolution and caching | [04. DNS Lookup and Name Resolution](commands/dns-lookup.md) |
| Path analysis with traceroute | [05. Traceroute and Network Path Analysis](commands/traceroute-analysis.md) |
| TCP ports and process identification | [06. TCP Port Connectivity and Service Testing](commands/port-connectivity.md) |

## Troubleshooting Flow

When a connection fails, I start locally and move outward: first the TCP/IP stack, then the default gateway, then external IP connectivity, then DNS, and finally the service port itself.

```mermaid
flowchart TD
    A["No internet connection"] --> B{"ping 127.0.0.1 works?"}
    B -- No --> C["Check TCP/IP stack and network adapter"]
    B -- Yes --> D{"ping default gateway works?"}
    D -- No --> E["Check Wi-Fi, ARP, routing table and VPN"]
    D -- Yes --> F{"ping 8.8.8.8 works?"}
    F -- No --> G["Check gateway routing and ISP connection"]
    F -- Yes --> H{"ping google.com works?"}
    H -- No --> I["DNS problem: test nslookup and flush DNS cache"]
    H -- Yes --> J["Test the service port with Test-NetConnection"]
```

---

## Tools & Technologies

**Operating System**
- Windows 11

**Command-Line Environments**
- Windows Command Prompt
- Windows PowerShell 5.1

**Networking Utilities**

- `ipconfig`
- `ping`
- `nslookup`
- `arp`
- `route`
- `tracert`
- `netstat`
- `Test-NetConnection`
- `Get-NetAdapter`
- `Get-NetIPConfiguration`
- `Get-NetIPInterface`
- `Get-NetRoute`
- `Get-NetNeighbor`
- `Get-NetAdapterStatistics`
- `Get-DnsClientCache`
- `Get-Service`
- `Get-Process`
- `tasklist`

**Version Control**
- Git
- GitHub

---

## Topics Covered

- IPv4 Addressing
- Subnet Masks
- Network Interfaces
- DHCP Configuration
- DNS Resolution
- DNS Client Cache
- Default Gateways
- Routing Tables
- ARP
- ICMP
- TCP Connectivity
- Network Ports and Services
- Network Troubleshooting

---

## Repository Structure

- `commands/` — Six documented networking labs, plus `_template.md`, the template for new labs.
- `README.md` — Project overview and documentation index.
- `LICENSE` — MIT License.

---

## Project Status

**Six practical labs completed.**

This repository documents hands-on networking experiments and troubleshooting scenarios performed in a Windows environment.

Labs 07–11 are planned and tracked in the [roadmap issue](https://github.com/IDA-ce/network-troubleshooting-lab/issues/4).

---

## License

This project is licensed under the MIT License.

See the [LICENSE](LICENSE) file for details.
