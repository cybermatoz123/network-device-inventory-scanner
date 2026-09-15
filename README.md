# Network Device Inventory Scanner

A PowerShell toolkit for authorized IPv4 subnet discovery, hostname resolution, and CSV inventory reporting on Windows.

## What it demonstrates

- ICMP reachability checks across a sample /24 subnet
- Reverse hostname resolution with an "Unknown" fallback
- CSV reporting for IP address, hostname, and online status
- PowerShell-native automation for lightweight infrastructure visibility

## Repository layout

- `scripts/NetworkScanner.ps1` - scanner implementation
- `reports/` - generated CSV reports
- `README.md` - usage and scope documentation

## Usage

1. Open `scripts/NetworkScanner.ps1` and review the sample $Subnet and $OutputFile values.
2. Run the script only against a network you own or are explicitly authorized to assess:

```powershell
& .\scripts\NetworkScanner.ps1
```

3. Review the generated CSV in `reports/`.

The checked-in subnet and output path are examples. Replace them for your lab or approved test environment, and do not commit real hostnames, addresses, or scan reports.

## Safety and scope

- Use only with written authorization for the target network.
- The script uses ICMP reachability checks and DNS hostname resolution; it is not a port scanner or vulnerability scanner.
- Treat generated reports as operational data and sanitize them before sharing publicly.

## Planned enhancements

- MAC address and vendor lookup
- Port scanning for approved test environments
- HTML dashboard reporting
- Multi-subnet and scheduled scans
- Network topology mapping and centralized reporting

## License

MIT
