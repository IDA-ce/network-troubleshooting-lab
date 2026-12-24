# Network Connectivity Testing

## Objective

Test network connectivity between a Windows system and local or external destinations using the `ping` command.

## Expected vs Actual

**Expected:** All three pings would succeed, with the loopback test responding almost instantly and the external tests taking longer.

**Actual:** All three tests succeeded with 0% packet loss, but the external latency was much higher than expected: an average of 263 ms to 8.8.8.8 and 292 ms to google.com, compared with 0 ms for loopback.

## Commands Used

```cmd
ping 127.0.0.1
ping 8.8.8.8
ping google.com
```

## Test Results

| Test | Destination | Average Latency | Packet Loss |
|---|---|---:|---:|
| Loopback | 127.0.0.1 | 0 ms | 0% |
| External IP | 8.8.8.8 | 263 ms | 0% |
| Domain Name | google.com | 292 ms | 0% |

## Observations

- The loopback address responded successfully.
- The external IP address responded to all four ICMP echo requests.
- The domain name was successfully resolved to an IPv4 address.
- All three tests completed without packet loss.
- External destinations showed higher response times than the local loopback interface.

## Analysis

- The successful loopback test indicates that the local TCP/IP stack was responding.
- The successful external IP test confirms connectivity to an external destination.
- The successful domain test demonstrates successful name resolution and ICMP communication.
- The measured external latency was relatively high during testing.

## What I Learned

Pinging in order — loopback, then an external IP address, then a domain name — separates three different questions: Is the local TCP/IP stack working? Is there external connectivity? Does name resolution work? A failure at each step points to a different layer of the problem.

## Next Question

Why was the external latency so high during this test, and would the results differ with the VPN connected versus disconnected?

## Conclusion

All three connectivity tests were successful.

The results demonstrated local TCP/IP functionality, external IP connectivity, and successful domain name resolution during the tests.

## Tools

- Windows Command Prompt
- Ping
