#!/bin/bash

VPN_BIN="/opt/cisco/secureclient/bin/vpn"
VPN_URL="IDC Two Factor VPN"
USERNAME="c0m0nsz"
PASSWORD="LightisLife\$0903"

# Check if command is provided
if [ $# -eq 0 ]; then
    echo "Error: No command provided. Usage: $0 {connect|disconnect} [authenticator_code]"
    exit 1
fi

COMMAND="$1"

case "$COMMAND" in
    "connect")
        # Check if authenticator code is provided
        if [ $# -lt 2 ]; then
            echo "Error: Authenticator code is required for connect command."
            echo "Usage: $0 connect <authenticator_code>"
            exit 1
        fi
        
        OTP_CODE="$2"

        $VPN_BIN -s <<EOF
connect "$VPN_URL"
$USERNAME
$PASSWORD
$OTP_CODE
y
EOF
        ;;
    
    "disconnect")
        
        $VPN_BIN -s <<EOF
disconnect
EOF
        ;;
    
    *)
        echo "Error: Invalid command '$COMMAND'. Valid commands are 'connect' or 'disconnect'."
        echo "Usage: $0 {connect|disconnect} [authenticator_code]"
        exit 1
        ;;
esac
