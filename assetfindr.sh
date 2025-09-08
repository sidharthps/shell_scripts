#!/bin/bash

read -p "enter domain to find the subdomains using assetfinder: " domain
assetfinder -subs-only $domain | tee subs.txt

cat subs.txt | httprobe | tee active.txt

cat active.txt | sort -u | tee sorted.txt

echo "Total domains found: " $(wc -l subs.txt)
echo "Active domains found: "$(wc -l active.txt)
echo "Sorted domains found: "$(wc -l sorted.txt)