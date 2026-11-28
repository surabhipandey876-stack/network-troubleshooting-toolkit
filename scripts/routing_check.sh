
#!/bin/bash

# MODULE 4: NETWORK ROUTING CHECKER

echo "=================================="
echo "      ROUTING DIAGNOSTICS"
echo "=================================="

echo ""
echo "1. Checking Routing Table..."

ip route

echo ""
echo "2. Checking Default Gateway..."

if ip route | grep -q "^default"
then
    echo "SUCCESS: Default gateway found."
else
    echo "FAILED: Default gateway not found."
fi

echo ""
echo "3. Tracing Network Route..."

traceroute -m 8 -w 2 -q 1 1.1.1.1

echo ""
echo "Routing diagnosis completed."

# Save results

echo "$(date): Routing check completed" >> logs/network.log
ip route >> logs/network.log

