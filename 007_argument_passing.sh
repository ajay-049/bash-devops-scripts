#!/bin/bash

# 1. Check if any arguments were passed
if [ $# -eq 0 ]; then
    echo "Error: No arguments provided."
    echo "Usage: $0 <first_name> <last_name> [hobbies...]"
    exit 1
fi

# 2. Access specific arguments by position
FIRST_NAME=$1
LAST_NAME=$2

echo "Script Name: $0"
echo "Total Arguments Passed: $#"
echo "Hello, $FIRST_NAME $LAST_NAME!"

# 3. Handle optional remaining arguments using a loop
if [ $# -gt 2 ]; then
    echo "Your hobbies are:"
    
    # Shift removes $1 and $2 so $@ only contains the remaining items
    shift 2 
    
    # Loop through all remaining arguments
    for hobby in "$@"; do
        echo " - $hobby"
    done
fi
