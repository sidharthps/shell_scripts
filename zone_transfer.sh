#!/bin/bash

read -p "enter domain to check possible zone tranfer domain: " domain

ns_servers=$(dig $domain ns +short)

for ns in $ns_servers
do
	echo "Attempting zone transfer for domain: $domain from server: $ns"
	dig axfr $domain @$ns
done
	
