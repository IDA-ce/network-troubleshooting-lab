**# Traceroute and Network Path Analysis**



**## Objective**



**Examine the network path between a Windows system and an external destination using the `tracert` command.**



**## Command Used**



**`tracert -d 8.8.8.8`**



**## Observations**



**- The destination was successfully reached after 13 hops.**

**- The first hop was the local default gateway.**

**- Several intermediate hops used private IPv4 addresses.**

**- Two intermediate hops did not respond within the timeout period.**

**- Subsequent hops continued responding after both timeouts.**

**- The destination responded successfully with an average RTT of approximately 80 ms.**



**## Test Results**



**| Hop | IP Address | Average RTT |**

**|---:|---|---:|**

**| 1 | 10.133.101.60 | 3 ms |**

**| 2 | No response | Timeout |**

**| 3 | 10.195.219.65 | 36 ms |**

**| 4 | 10.185.98.53 | 36 ms |**

**| 5 | 10.185.98.38 | 41 ms |**

**| 6 | 10.21.251.94 | 36 ms |**

**| 7 | 10.41.0.10 | 36 ms |**

**| 8 | 85.132.90.121 | 41 ms |**

**| 9 | No response | Timeout |**

**| 10 | 72.14.195.224 | 80 ms |**

**| 11 | 142.251.244.71 | 93 ms |**

**| 12 | 172.253.65.43 | 88 ms |**

**| 13 | 8.8.8.8 | 80 ms |**



**## Analysis**



**- The first hop represented the local default gateway.**

**- Private IPv4 addresses appeared in several intermediate hops.**

**- Two routers did not return traceroute responses.**

**- Later hops responded successfully, indicating that the missing responses did not prevent the trace from reaching its destination.**

**- The final destination was successfully reached.**



**A timeout at an intermediate hop does not necessarily indicate packet loss or a network failure. Routers may filter or limit ICMP responses while continuing to forward traffic.**



**## Conclusion**



**The traceroute test successfully identified a 13-hop path to the destination.**



**The results demonstrated how routers forward traffic across different network segments and how intermediate devices may handle ICMP responses differently.**



**## Tools**



**- Windows PowerShell**

**- Tracert**



