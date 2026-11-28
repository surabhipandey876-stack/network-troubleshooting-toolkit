
#!/bin/bash

# NETWORK TROUBLESHOOTING TOOLKIT
# Main Interactive Menu

connectivity_check() {

    echo ""
    echo "Checking Internet Connectivity..."

    if ping -c 4 -W 2 1.1.1.1 > /dev/null 2>&1
    then
        echo "SUCCESS: Internet is working."
        echo "$(date): Connectivity SUCCESS" >> logs/network.log
    else
        echo "FAILED: Internet is not reachable."
        echo "$(date): Connectivity FAILED" >> logs/network.log
    fi
}

dns_check() {

    echo ""
    echo "Checking DNS Resolution..."

    if nslookup google.com > /dev/null 2>&1
    then
        echo "SUCCESS: DNS is working."
        nslookup google.com
        echo "$(date): DNS SUCCESS" >> logs/network.log
    else
        echo "FAILED: DNS resolution problem."
        echo "$(date): DNS FAILED" >> logs/network.log
    fi
}

ip_config_check() {

    echo ""
    echo "Checking IP Configuration..."

    ip -brief addr

    echo "$(date): IP Configuration Check" >> logs/network.log
    ip -brief addr >> logs/network.log
}

# INTERACTIVE MENU

while true
do

    echo ""
    echo "=========================================="
    echo "     NETWORK TROUBLESHOOTING TOOLKIT"
    echo "=========================================="

    echo "1. Internet Connectivity"
    echo "2. DNS Resolution"
    echo "3. IP Configuration"
    echo "4. Routing Diagnostics"
    echo "5. Port Availability"
    echo "6. Firewall Status"
    echo "7. Generate Network Report"
    echo "8. View Diagnostic Logs"
    echo "9. Exit"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case $choice in

        1)
            connectivity_check
            ;;

        2)
            dns_check
            ;;

        3)
            ip_config_check
            ;;

        4)
            bash scripts/routing_check.sh
            ;;

        5)
            bash scripts/port_check.sh
            ;;

        6)
            bash scripts/firewall_check.sh
            ;;

        7)
            bash scripts/generate_report.sh
            ;;

        8)
            cat logs/network.log
            ;;

        9)
            echo "Thank you for using Network Toolkit!"
            break
            ;;

        *)
            echo "Invalid choice! Please select 1-9."
            ;;

    esac

    read -p "Press Enter to continue..."

done
