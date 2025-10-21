#!/bin/bash

# Function to get the geolocation of an IP using ip-api.com
get_ip_location() {
    ip=$1
    response=$(curl -s "http://ip-api.com/json/${ip}")
    city=$(echo $response | jq -r '.city // "N/A"')
    region=$(echo $response | jq -r '.regionName // "N/A"')
    country=$(echo $response | jq -r '.country // "N/A"')
    org=$(echo $response | jq -r '.org // "N/A"')
    
    # Display only if the country is not "United States"
    if [ "$country" != "United States" ]; then
        echo "IP: $ip, City: $city, Region: $region, Country: $country, Org: $org"
    fi
}

# Check if the file path is provided as an argument
if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_with_ip_addresses>"
    exit 1
fi

file_path=$1

# Check if the file exists
if [ ! -f "$file_path" ]; then
    echo "File not found!"
    exit 1
fi

# Read IP addresses from the file and get their locations
while IFS= read -r ip; do
    if [[ ! -z "$ip" ]]; then
        get_ip_location "$ip"
    fi
done < "$file_path"
