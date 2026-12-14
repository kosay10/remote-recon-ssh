#!/bin/bash

SSH_USER="kali"
SSH_HOST="192.168.1.41"

install_tools() {
    for tool in tor whois nmap sshpass; do
        if ! command -v $tool &> /dev/null; then
            sudo apt-get install -y $tool
        fi
    done
}

check_anonymity() {
    IP_INFO=$(curl -s ifconfig.me)
    GEO_INFO=$(curl -s ipinfo.io/country)
    if [[ "$GEO_INFO" == "YourRealCountry" ]]; then
        echo "Not anonymous. Exiting."
        exit 1
    fi
    echo "Anonymous. Spoofed Country: $GEO_INFO"
}

get_target() {
    read -p "Enter target IP or domain: " TARGET
}

run_remote_commands() {
    ssh $SSH_USER@$SSH_HOST << EOF
        echo "Connected to remote server."
        echo "Server IP: \$(curl -s ifconfig.me)"
        echo "Server Country: \$(curl -s ipinfo.io/country)"
        echo "Uptime: \$(uptime -p)"
        whois $TARGET > whois_results.txt
        nmap -Pn $TARGET > nmap_results.txt
EOF
}

save_results() {
    scp $SSH_USER@$SSH_HOST:whois_results.txt .
    scp $SSH_USER@$SSH_HOST:nmap_results.txt .
    echo "$(date): Scanned $TARGET" >> log.txt
}

install_tools
check_anonymity
get_target
run_remote_commands
save_results

echo "Process completed!"
