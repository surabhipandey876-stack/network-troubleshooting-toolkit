
#!/bin/bash

# MODULE 7: NETWORK REPORT GENERATOR

REPORT="logs/report_$(date +%Y%m%d_%H%M%S).txt"

echo "Generating Network Diagnostic Report..."

{

echo "======================================"
echo "     NETWORK DIAGNOSTIC REPORT"
echo "======================================"

echo ""
echo "Date: $(date)"
echo "Hostname: $(hostname)"

echo ""
echo "1. INTERNET CONNECTIVITY"
echo "--------------------------------------"
ping -c 4 -W 2 1.1.1.1

echo ""
echo "2. DNS RESOLUTION"
echo "--------------------------------------"
nslookup google.com

echo ""
echo "3. IP CONFIGURATION"
echo "--------------------------------------"
ip -brief addr

echo ""
echo "4. ROUTING TABLE"
echo "--------------------------------------"
ip route

echo ""
echo "5. LISTENING PORTS"
echo "--------------------------------------"
ss -tuln

echo ""
echo "6. FIREWALL STATUS"
echo "--------------------------------------"
sudo ufw status verbose

echo ""
echo "7. PREVIOUS DIAGNOSTIC LOGS"
echo "--------------------------------------"
cat logs/network.log

echo ""
echo "======================================"
echo "       REPORT COMPLETED"
echo "======================================"

} > "$REPORT" 2>&1

echo "Report generated successfully!"
echo "Saved at: $REPORT"
