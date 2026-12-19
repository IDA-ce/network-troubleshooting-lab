**# TCP Port Connectivity and Service Testing**



**## Objective**



**Test TCP connectivity to remote services and examine listening ports and established connections on a Windows system.**



**## Commands Used**



**- `Test-NetConnection example.com -Port 80`**

**- `Test-NetConnection example.com -Port 443`**

**- `netstat -ano`**

**- `Get-Process`**

**- `tasklist /svc`**



**## TCP Connectivity Tests**



**| Test | Port | Result |**

**|---|---:|---|**

**| HTTP | 80 | Successful |**

**| HTTPS | 443 | Successful |**



**Both tests returned `TcpTestSucceeded: True`.**



**## Observations**



**- TCP connections to ports 80 and 443 were successfully established.**

**- The Wi-Fi interface was used for both tests.**

**- Multiple local ports were in the LISTENING state.**

**- Several established TCP connections were identified.**

**- Some listening ports were associated with Windows services.**

**- Several listening ports were associated with Acer background applications.**

**- Steam and OneDrive processes were also identified among the active network processes.**

**- Localhost connections were observed between processes on the same system.**



**## Process Identification**



**The `netstat -ano` command displayed process IDs (PIDs) associated with network connections.**



**The `Get-Process` command was used to identify the corresponding process names.**



**Examples of identified processes included:**



**- `svchost`**

**- `steam`**

**- `explorer`**

**- `OneDrive.Sync.Service`**

**- Acer background services**



**The Windows System process (PID 4) also owned several listening ports.**



**## Analysis**



**- Port 80 is commonly used for HTTP communication.**

**- Port 443 is commonly used for HTTPS communication.**

**- The successful TCP tests confirmed that connections to both destination ports were possible.**

**- Listening ports indicate that applications or system components are waiting for incoming connections.**

**- Established connections indicate active TCP sessions.**

**- Process IDs can be used to identify which applications own network connections.**



**A listening port does not automatically mean that it is accessible from the internet. Firewall rules and network configuration also determine accessibility.**



**## Conclusion**



**The experiments demonstrated successful TCP connectivity to HTTP and HTTPS services.**



**The `netstat` command provided information about local listening ports and established connections, while process identification helped associate network activity with running applications and Windows components.**



**## Tools**



**- Windows PowerShell 5.1**

**- Test-NetConnection**

**- Netstat**

**- Get-Process**

**- Tasklist**

