**# DNS Lookup and Name Resolution**



**## Objective**



**Understand how DNS resolves domain names into IP addresses and how Windows manages its local DNS Client Cache.**



**## Commands Used**



**### DNS Lookup**



**```powershell**

**nslookup example.com**

**nslookup example.com 8.8.8.8**

**```**



**### DNS Cache Inspection**



**```powershell**

**Get-Service Dnscache**

**Get-DnsClientCache -Name "example.com"**

**ipconfig /displaydns**

**```**



**### DNS Cache Management**



**```cmd**

**ipconfig /flushdns**

**```**



**## Observations**



**- The default DNS server successfully resolved `example.com`.**

**- Google Public DNS (`8.8.8.8`) returned the same set of IPv4 and IPv6 addresses.**

**- The DNS Client service was running.**

**- Two IPv4 records for `example.com` were found in the DNS Client Cache.**

**- The observed TTL for these records was 36 seconds.**

**- The `ipconfig /flushdns` command successfully cleared the DNS Resolver Cache.**

**- A subsequent Ping request resolved the domain again.**

**- The DNS cache contained records for `example.com` after the new request.**



**## Test Results**



**| Test | Result |**

**|---|---|**

**| Default DNS Lookup | Successful |**

**| Google DNS Lookup | Successful |**

**| DNS Client Service | Running |**

**| DNS Cache Inspection | Successful |**

**| DNS Cache Flush | Successful |**

**| DNS Resolution After Flush | Successful |**



**## Analysis**



**- DNS translates domain names into IP addresses.**

**- Multiple IP addresses can be associated with a single domain name.**

**- The DNS Client Cache stores previously resolved DNS records temporarily.**

**- TTL determines how long a cached DNS record remains valid.**

**- The `ipconfig /flushdns` command clears the local DNS Resolver Cache.**

**- A new request can trigger DNS resolution and populate the cache again.**



**The IP address returned during the second Ping test differed from the first test, but both addresses had appeared in the earlier DNS results.**



**## Conclusion**



**The experiments demonstrated successful DNS resolution using both the default DNS server and Google Public DNS.**



**The DNS Client Cache was inspected, successfully cleared, and subsequently populated again after another domain resolution request.**



**## Tools**



**- Windows PowerShell 5.1**

**- Windows Command Prompt**

**- NSLookup**

**- Ping**

**- Get-DnsClientCache**

**- IPConfig**

