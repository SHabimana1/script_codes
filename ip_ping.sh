#!/bin/bash

#Description: In the interview, they give you an IP address and they ask you to create a script to ping that ip address

# below is the script
#

ping 198.58.114.252  -4 -c 4

if [ $? -eq 0 ]
then 
	echo "Host is available"
else
	echo " Something went wrong"

fi

