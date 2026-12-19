**# Network Interface Configuration**



**## Objective**



**Identify and examine network interface configurations on a Windows system using the `ipconfig /all` command.**



**## Command Used**



**```cmd**

**ipconfig /all**

**```**



**## Key Parameters**



**| Parameter | Description |**

**|---|---|**

**| IPv4 Address | Identifies a device on an IPv4 network. |**

**| Subnet Mask | Defines the network and host portions of an IPv4 address. |**

**| Default Gateway | Provides a route to networks outside the local network. |**

**| DNS Server | Resolves domain names into IP addresses. |**

**| Physical Address | Represents the MAC address of a network interface. |**

**| DHCP Enabled | Indicates whether network settings are assigned automatically. |**



**## Observations**



**- The Wi-Fi adapter was connected and had an IPv4 configuration.**

**- DHCP was enabled on the Wi-Fi interface.**

**- The subnet mask was `255.255.255.0` (/24).**

**- The default gateway, DHCP server, and DNS server used the same address.**

**- The Ethernet adapter was disconnected.**



**## Analysis**



**- The Wi-Fi interface was using automatic IP configuration through DHCP.**

**- A `/24` subnet mask indicates that the first 24 bits represent the network prefix.**

**- The default gateway provides connectivity to destinations outside the local network.**

**- The DNS server is responsible for resolving domain names into IP addresses.**



**## Conclusion**



**The system had an active wireless network connection with DHCP-based IP configuration.**



**The `ipconfig /all` command provided useful information about network interfaces, IP addressing, subnet configuration, DHCP, and DNS settings.**



**## Tools**



**- Windows Command Prompt**

**- IPConfig**



