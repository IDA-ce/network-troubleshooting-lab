# Network Interface Configuration

## Objective

Identify and examine network interface configurations on a Windows system using the `ipconfig /all` command.

## Expected vs Actual

**Expected:** The connected Wi-Fi adapter would show an IPv4 address, subnet mask, default gateway, and DNS server assigned automatically by DHCP.

**Actual:** That is what the output showed, with one detail worth noting: the default gateway, DHCP server, and DNS server all used the same address, which is common on a home network where one router provides all three services. The Ethernet adapter was disconnected and had no active configuration.

## Command Used

```cmd
ipconfig /all
```

## Key Parameters

| Parameter | Description |
|---|---|
| IPv4 Address | Identifies a device on an IPv4 network. |
| Subnet Mask | Defines the network and host portions of an IPv4 address. |
| Default Gateway | Provides a route to networks outside the local network. |
| DNS Server | Resolves domain names into IP addresses. |
| Physical Address | Represents the MAC address of a network interface. |
| DHCP Enabled | Indicates whether network settings are assigned automatically. |

## Observations

- The Wi-Fi adapter was connected and had an IPv4 configuration.
- DHCP was enabled on the Wi-Fi interface.
- The subnet mask was `255.255.255.0` (/24).
- The default gateway, DHCP server, and DNS server used the same address.
- The Ethernet adapter was disconnected.

## Analysis

- The Wi-Fi interface was using automatic IP configuration through DHCP.
- A `/24` subnet mask indicates that the first 24 bits represent the network prefix.
- The default gateway provides connectivity to destinations outside the local network.
- The DNS server is responsible for resolving domain names into IP addresses.

## What I Learned

`ipconfig /all` is the right first command when checking how a Windows system is configured on a network. It shows not just the IP address, but also where that configuration came from (DHCP or manual), the subnet size, and which device acts as gateway and DNS server.

## Next Question

What happens to this configuration when the DHCP lease is released and renewed — does the system get the same address back? (Planned as Lab 07.)

## Conclusion

The system had an active wireless network connection with DHCP-based IP configuration.

The `ipconfig /all` command provided useful information about network interfaces, IP addressing, subnet configuration, DHCP, and DNS settings.

## Tools

- Windows Command Prompt
- IPConfig
