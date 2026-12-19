# Network Troubleshooting Lab

**Practical networking experiments and troubleshooting exercises using Windows tools.**

A hands-on project focused on exploring network configurations, understanding connectivity, and investigating common networking issues.

---

## About

This repository contains practical networking exercises performed on Windows 11 using Command Prompt and PowerShell.

Each lab documents a specific networking concept through commands, observations, test results, and technical analysis.

## Labs

### 01. Network Interface Configuration

Exploring network adapters and examining IP addressing, subnet masks, default gateways, and DNS settings.

[View Lab →](commands/ip-configuration.md)

### 02. Network Connectivity Testing

Testing local and external network connectivity using ICMP and the `ping` command.

[View Lab →](commands/connectivity-test.md)

### 03. Gateway Connectivity Troubleshooting

Investigating gateway and DNS connectivity issues and examining the impact of a VPN connection on local network communication.

[View Lab →](commands/gateway-troubleshooting.md)

### 04. DNS Lookup and Name Resolution

Exploring DNS resolution, comparing DNS servers, and investigating the Windows DNS Client Cache.

[View Lab →](commands/dns-lookup.md)

### 05. Traceroute and Network Path Analysis

Examining network paths, router hops, and response times using the Windows `tracert` command.

[View Lab →](commands/traceroute-analysis.md)

### 06. TCP Port Connectivity and Service Testing

Testing TCP connections, examining listening ports, and identifying processes associated with network activity.

[View Lab →](commands/port-connectivity.md)

---

## Tools

**Operating System**
- Windows 11

**Command-Line Tools**
- Command Prompt (CMD)
- Windows PowerShell 5.1

**Networking Utilities**
- IPConfig
- Ping
- NSLookup
- ARP
- Route
- Test-NetConnection
- Get-NetAdapter
- Get-NetRoute

**Version Control**
- Git
- GitHub

---

## Topics Covered

- IPv4 Addressing
- Subnet Masks
- Network Interfaces
- Default Gateways
- DNS Resolution
- Routing Tables
- ARP
- ICMP
- Network Troubleshooting

---

## Project Structure

```text
network-troubleshooting-lab/
│
├── commands/
│   ├── ip-configuration.md
│   ├── connectivity-test.md
│   └── gateway-troubleshooting.md
│
├── screenshots/
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## Project Status

**In Progress**

More networking exercises and troubleshooting scenarios will be added as the project evolves.

---

## License

This project is licensed under the MIT License.
See [LICENSE](LICENSE) for details.
