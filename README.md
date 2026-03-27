# Network Troubleshooter

Network Troubleshooter is a simple command-line tool for diagnosing basic network and connectivity issues.

It performs a series of checks to help identify where a problem may exist, including DNS resolution, connectivity, HTTP response, and active connections.

---

## Features

- DNS lookup using `dig`
- Connectivity test using `ping`
- HTTP response check using `curl`
- Active TCP connection count using `ss`

---

## Example Usage

```bash
./network_troubleshooter.sh google.com
