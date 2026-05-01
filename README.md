# WiFi Security Auditor 🔒

A cybersecurity educational tool for WiFi network auditing built with **Ruby** and **Java** on Kali Linux.

> ⚠️ **Disclaimer**: This tool is for **educational purposes and authorized penetration testing only**. Never use on networks without explicit permission.

## Features

| Module | Language | Functionality |
|--------|----------|---------------|
| WiFi Scanner | Ruby | Network discovery, monitor mode, vulnerability detection |
| Password Analyzer | Java | WiFi password strength evaluation |
| Report Generator | Ruby | Security audit reporting |

## Tech Stack

- **Ruby**: WiFi scanning and network analysis
- **Java**: Password strength cryptography analysis
- **Kali Linux**: Penetration testing environment
- **Aircrack-ng**: Underlying WiFi tools
- **Bash**: Terminal interface orchestration

## Installation (Kali Linux)

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/wifi-security-auditor.git
cd wifi-security-auditor

# Install dependencies
sudo apt update
sudo apt install -y ruby-full openjdk-21-jdk aircrack-ng iw

# Make executable
chmod +x wifi-auditor.sh
```

## Usage

```bash
# Run the main terminal interface
sudo ./wifi-auditor.sh
```

### Menu Options

1. **Scan WiFi Networks** - Detect nearby networks with security analysis
2. **Analyze Password Strength** - Evaluate WiFi password security
3. **Check Interface Status** - View WiFi adapter information
4. **Enable Monitor Mode** - Put interface in monitoring mode
5. **View Audit Report** - Display generated security report
6. **Exit**

## Project Structure

## Ethical Guidelines

- ✅ Use only on networks you own
- ✅ Get written permission before testing
- ✅ Follow local laws and regulations
- ❌ Never attack public networks without authorization
- ❌ Don't use for malicious purposes

## Learning Outcomes

By building this project, you'll learn:
- WiFi security protocols (WEP, WPA, WPA2, WPA3)
- Monitor mode and packet capture concepts
- Password cryptography and entropy
- Ruby and Java programming for security
- Kali Linux terminal tools
- Git and GitHub workflow

## License

MIT License - Educational use only

## Contributing

Contributions welcome for educational improvements!
