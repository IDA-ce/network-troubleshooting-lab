# Network Connectivity Testing

## Objective

Test network connectivity between a Windows system and local or external destinations using the `ping` command.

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

## Conclusion

All three connectivity tests were successful.

The results demonstrated local TCP/IP functionality, external IP connectivity, and successful domain name resolution during the tests.

## Tools

- Windows Command Prompt
- Ping
