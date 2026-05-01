#!/bin/bash

# WiFi Security Auditor - Main Terminal Interface
# Compatible with Kali Linux

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════╗"
echo "║     WiFi Security Auditor Tool              ║"
echo "║     For Educational/Ethical Use Only        ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"

while true; do
    echo -e "${GREEN}Main Menu:${NC}"
    echo "1. Scan WiFi Networks (Ruby)"
    echo "2. Analyze Password Strength (Java)"
    echo "3. Check Interface Status"
    echo "4. Enable Monitor Mode"
    echo "5. View Audit Report"
    echo "6. Exit"
    echo
    read -p "Select option [1-6]: " choice

    case $choice in
        1)
            echo -e "${YELLOW}Running WiFi Scanner...${NC}"
            ruby ruby-modules/wifi_scanner.rb
            ;;
        2)
            echo -e "${YELLOW}Compiling Java Password Analyzer...${NC}"
            javac java-modules/PasswordStrengthAnalyzer.java
            echo -e "${YELLOW}Running Password Analyzer...${NC}"
            java -cp java-modules PasswordStrengthAnalyzer
            ;;
        3)
            echo -e "${YELLOW}WiFi Interface Status:${NC}"
            iw dev 2>/dev/null | grep Interface
            ;;
        4)
            read -p "Enter interface name (e.g., wlan0mon): " iface
            sudo ip link set $iface down
            sudo iw $iface set monitor none
            sudo ip link set $iface up
            echo -e "${GREEN}Monitor mode enabled on $iface${NC}"
            ;;
        5)
            if [ -f "docs/wifi_scan_report.txt" ]; then
                cat docs/wifi_scan_report.txt
            else
                echo -e "${RED}No report found. Run a scan first.${NC}"
            fi
            ;;
        6)
            echo -e "${GREEN}Exiting...${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option${NC}"
            ;;
    esac
    echo
    read -p "Press Enter to continue..."
    clear
done
