# TCP Port Connectivity and Service Testing

## Objective

Test TCP connectivity to remote services and examine listening ports and established connections on a Windows system.

## Expected vs Actual

**Expected:** TCP tests to ports 80 and 443 on `example.com` would succeed, and `netstat` would show a mix of listening ports and established connections owned by different processes.

**Actual:** Both tests returned `TcpTestSucceeded: True`. Locally, multiple ports were in the LISTENING state and several connections were ESTABLISHED, owned by both Windows system processes and third-party background applications, including localhost connections between processes on the same system.

## Commands Used

- `Test-NetConnection example.com -Port 80`
- `Test-NetConnection example.com -Port 443`
- `netstat -ano | findstr LISTENING`
- `netstat -ano | findstr ESTABLISHED`
- `Get-Process`
- `tasklist /svc`

## TCP Connectivity Tests

| Test | Port | Result |
|---|---:|---|
| HTTP | 80 | Successful |
| HTTPS | 443 | Successful |

Both tests returned `TcpTestSucceeded: True`.

## Observations

- TCP connections to ports 80 and 443 were successfully established.
- The Wi-Fi interface was used for both tests.
- Multiple local ports were found in the LISTENING state.
- Several established TCP connections were identified.
- Some listening ports were associated with Windows system processes.
- Other ports were associated with third-party background applications.
- Localhost connections were observed between processes on the same system.

## Process Identification

The `netstat -ano` command displayed process IDs (PIDs) associated with network connections.

The `Get-Process` command was used to identify the corresponding process names.

The inspected processes included Windows system components and third-party applications.

The Windows System process was also identified as the owner of several listening ports.

## Analysis

- Port 80 is commonly used for HTTP communication.
- Port 443 is commonly used for HTTPS communication.
- Successful TCP tests confirmed that connections to both destination ports were possible.
- Listening ports indicate that applications or system components are waiting for incoming connections.
- Established connections indicate active TCP sessions.
- Process IDs can help identify which applications own network connections.

A listening port does not automatically mean that it is accessible from the internet. Firewall rules and network configuration also determine accessibility.

## What I Learned

Connectivity has layers: reaching a host is not the same as reaching a specific service port on it, and `Test-NetConnection -Port` tests that directly. Locally, `netstat -ano` combined with `Get-Process` connects every listening port and active session back to the process that owns it. A listening port also does not automatically mean it is reachable from the internet — firewall rules decide that.

## Next Question

How does a closed port respond compared with a port blocked by a firewall, and how can the two cases be told apart?

## Conclusion

The experiments demonstrated successful TCP connectivity to HTTP and HTTPS services.

The `netstat` command provided information about local listening ports and established connections, while process identification helped associate network activity with running applications and Windows components.

## Tools

- Windows PowerShell 5.1
- Test-NetConnection
- Netstat
- Findstr
- Get-Process
- Tasklist
