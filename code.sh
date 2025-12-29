#!/bin/bash

# JSON file containing the users and their respective details
JSON_FILE="users.json"

# Prompt for the username
echo "Enter the username:"
read username

# Use jq to extract the relevant SSH details for the user from the JSON file
user_info=$(jq -r --arg username "$username" '.[] | select(.username == $username)' "$JSON_FILE")

# Check if user info was found
if [ -z "$user_info" ]; then
    echo "User not found in the JSON file."
    exit 1
fi

# Extract the hostname and port (or any other information you need)
hostname=$(echo "$user_info" | jq -r '.hostname')
port=$(echo "$user_info" | jq -r '.port')

# If you need other info like username for SSH (if it's different from input)
# username_ssh=$(echo "$user_info" | jq -r '.username')

# Run the SSH command to connect to the respective server
echo "Connecting to $hostname on port $port..."
ssh "$username"@"$hostname" -p "$port"
