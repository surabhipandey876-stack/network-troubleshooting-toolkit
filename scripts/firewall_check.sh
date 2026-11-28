
#!/bin/bash

# MODULE 6: FIREWALL CHECKER

echo "=================================="
echo "       FIREWALL DIAGNOSTICS"
echo "=================================="

echo ""
echo "1. Checking UFW Firewall Status..."
echo "----------------------------------"

FIREWALL_STATUS=$(sudo ufw status verbose 2>&1)

echo "$FIREWALL_STATUS"

if echo "$FIREWALL_STATUS" | grep -q "^Status: active"
then
    echo ""
    echo "SUCCESS: UFW Firewall is ACTIVE."
    echo "$(date): UFW Firewall ACTIVE" >> logs/network.log

elif echo "$FIREWALL_STATUS" | grep -q "^Status: inactive"
then
    echo ""
    echo "WARNING: UFW Firewall is INACTIVE."
    echo "$(date): UFW Firewall INACTIVE" >> logs/network.log

else
    echo ""
    echo "ERROR: Unable to determine UFW status."
    echo "$(date): UFW status check failed" >> logs/network.log
fi

echo ""
echo "2. Checking Firewall Rules..."
echo "----------------------------------"

sudo ufw status numbered

echo ""
echo "Firewall diagnosis completed."
