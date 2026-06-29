#!/bin/bash

# Define the path to the configuration file
CONFIG_FILE="007_argument_passing.sh"

# Check if the file exists and is a regular file
if [ -f "$CONFIG_FILE" ]; then
    echo "Configuration file found. Reading contents..."
    cat "$CONFIG_FILE"
else
    echo "Error: Configuration file '$CONFIG_FILE' does not exist."
    exit 1
fi
