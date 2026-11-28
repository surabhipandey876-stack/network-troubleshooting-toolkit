
#!/bin/bash

# MODULE 5: PORT AVAILABILITY CHECKER

echo "=================================="
echo "       PORT DIAGNOSTICS"
echo "=================================="

echo ""
echo "1. Checking Listening Ports..."
echo "----------------------------------"

ss -tuln

echo ""
echo "2. Checking Listening Ports using NETSTAT..."
echo "----------------------------------"

netstat -tuln

echo ""
echo "3. Test a Remote TCP Port"
echo "----------------------------------"

read -p "Enter destination host (e.g. google.com): " HOST
read -p "Enter port number (e.g. 443): " PORT

if [[ ! "$PORT" =~ ^[0-9]+$ ]] || (( PORT < 1 || PORT > 65535 ))
then
    echo "ERROR: Invalid port number."
else
    if nc -z -w 3 "$HOST" "$PORT"
    then
        echo "SUCCESS: TCP port $PORT is reachable on $HOST."
        echo "$(date): Port $PORT reachable on $HOST" >> logs/network.log
    else
        echo "FAILED: Could not connect to $HOST on port $PORT."
        echo "Check the service, firewall, and network."
        echo "$(date): Port $PORT unreachable on $HOST" >> logs/network.log
    fi
fi

echo ""
echo "Port diagnostics completed."
