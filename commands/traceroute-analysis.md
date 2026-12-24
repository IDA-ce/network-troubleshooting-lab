
# Traceroute and Network Path Analysis

## Objective

Examine the network path between a Windows system and an external destination using the `tracert` command.

## Expected vs Actual

**Expected:** The trace would show each router hop between the local gateway and 8.8.8.8, with round-trip times gradually increasing along the path.

**Actual:** The destination was reached in 13 hops with an average RTT of about 80 ms, but two intermediate hops (2 and 9) did not respond at all, and RTT did not increase smoothly — one intermediate hop averaged 93 ms, higher than the destination itself. Several early hops also used private IPv4 addresses.

## Command Used

`tracert -d 8.8.8.8`

## Command Description

- `tracert`: Displays the route taken by packets to reach a destination.
- `-d`: Prevents hostname resolution for intermediate router IP addresses.
- `8.8.8.8`: Destination IP address (Google Public DNS).

## Observations

- The destination was successfully reached after 13 hops.
- The first hop represented the local default gateway.
- Several intermediate hops used private IPv4 addresses.
- Two intermediate hops (2 and 9) did not respond within the timeout period.
- Subsequent hops continued responding after both timeouts.
- The final destination responded successfully.
- The average round-trip time to the destination was approximately 80 ms.
- Intermediate router IP addresses have been anonymized to protect network information.

## Test Results

The following table summarizes the three RTT measurements recorded for each hop.

Average values are rounded to the nearest whole millisecond.

| Hop | IP Address / Description | RTT 1 | RTT 2 | RTT 3 | Average RTT |
|---:|---|---:|---:|---:|---:|
| 1 | Local Gateway | 5 ms | 1 ms | 2 ms | 3 ms |
| 2 | No Response | - | - | - | Timeout |
| 3 | Private Network Hop 1 | 41 ms | 39 ms | 27 ms | 36 ms |
| 4 | Private Network Hop 2 | 32 ms | 47 ms | 29 ms | 36 ms |
| 5 | Private Network Hop 3 | 41 ms | 50 ms | 31 ms | 41 ms |
| 6 | Private Network Hop 4 | 25 ms | 39 ms | 43 ms | 36 ms |
| 7 | Private Network Hop 5 | 32 ms | 37 ms | 39 ms | 36 ms |
| 8 | Public Network Hop 1 | 44 ms | 39 ms | 40 ms | 41 ms |
| 9 | No Response | - | - | - | Timeout |
| 10 | Public Network Hop 2 | 82 ms | 80 ms | 77 ms | 80 ms |
| 11 | Public Network Hop 3 | 109 ms | 92 ms | 77 ms | 93 ms |
| 12 | Public Network Hop 4 | 89 ms | 97 ms | 79 ms | 88 ms |
| 13 | Destination (8.8.8.8) | 80 ms | 78 ms | 82 ms | 80 ms |

## Analysis

- The first hop represented the local default gateway.
- Private IPv4 addresses appeared in several intermediate hops.
- The trace included two non-responsive intermediate hops.
- Later hops responded successfully, indicating that the missing responses did not prevent the trace from reaching its destination.
- The final destination, `8.8.8.8`, was successfully reached.
- The destination had an average RTT of approximately 80 ms.

A timeout at an intermediate hop does not necessarily indicate packet loss or a network failure. Routers may filter or limit ICMP responses while continuing to forward traffic.

RTT values can also vary between hops due to network conditions, routing paths, and ICMP response handling. A higher RTT at an intermediate hop does not necessarily indicate a problem at that specific router.

## What I Learned

A timeout at an intermediate hop does not mean the path is broken: routers may filter or rate-limit ICMP responses while still forwarding traffic, which is why later hops kept responding. RTT at a single hop is also not a reliable sign of a problem at that router.

## Next Question

How does the path to a different destination compare, and where do the private-address hops end and the public path begin?

## Conclusion

The traceroute test successfully identified a 13-hop network path to the destination.

The results demonstrated how packets travel through multiple network segments and how intermediate routers may handle ICMP responses differently.

The experiment also provided practical experience in examining hop addresses, round-trip times, and non-responsive network devices.

## Tools

- Windows PowerShell 5.1
- Tracert
