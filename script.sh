#!/bin/bash

# Description :  Script

echo "Configuring your server please wait..."
echo
sleep 4
yum install git -y
useradd ansible
mkdir -p /opt/deploy/logs
yum install curl wget -y

echo "Your server was successfully completed. Thank you!"

