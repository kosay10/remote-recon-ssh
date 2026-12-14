# Remote Recon via SSH (NX201)

A Bash tool that performs reconnaissance scans (`whois`, `nmap`) from a remote server over SSH instead of running them directly from the local machine — keeping the local IP out of the scan traffic.

## What it does

1. Checks that required tools (`tor`, `whois`, `nmap`, `sshpass`) are installed, and installs any that are missing.
2. Verifies the connection is anonymized (checks outbound geo via `ipinfo.io`) before proceeding.
3. Prompts for a target IP or domain.
4. Connects to a remote Kali Linux host over SSH and runs `whois` and `nmap -Pn` against the target.
5. Pulls the result files back to the local machine via `scp`.
6. Logs every scan performed (target + timestamp) to `log.txt`.

## Lab setup

- **Client:** Kali Linux (runs the script)
- **Remote host:** Kali Linux (executes the actual scans)
- **Connection:** SSH, used to send commands to the remote host and retrieve results

This was built and tested entirely inside a closed lab network — no scans were run against systems outside of machines I controlled.

## Example run

```
Anonymous. Spoofed Country: IL
Enter target IP or domain: 8.8.8.8
Connected to remote server.
Server IP: 77.137.70.207
Server Country: IL
whois_results.txt
nmap_results.txt
Process completed!
```

`whois` identified the target as belonging to Google LLC; `nmap` found two open ports: 53 (DNS) and 443 (HTTPS).

## Tools used

`bash`, `ssh`, `scp`, `nmap`, `whois`, `curl`

## What I learned

- Running recon through an intermediary host instead of directly from the local machine, and why that separation matters operationally.
- Using SSH to execute commands on a remote system and pull results back programmatically.
- Structuring a Bash script around sequential functions (install → verify → prompt → execute → retrieve → log).
- Keeping a simple audit log of every action taken.

## Disclaimer

Built for educational purposes in an isolated lab environment as part of a cybersecurity degree. Only used against infrastructure I owned or controlled, or public DNS resolvers (e.g. 8.8.8.8) for testing `whois`/`nmap` output.
