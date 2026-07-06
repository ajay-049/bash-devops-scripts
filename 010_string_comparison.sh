#!/bin/bash

str1="apple"
str2="banana"
str3="apple"
empty_str=""

echo "--- 1. Checking Equality and Inequality ---"
# Check if strings are equal
if [[ "$str1" == "$str3" ]]; then
    echo "Success: '$str1' and '$str3' are identical."
fi

# Check if strings are not equal
if [[ "$str1" != "$str2" ]]; then
    echo "Success: '$str1' and '$str2' are different."
fi


echo -e "\n--- 2. Checking Alphabetical Order ---"
# Check if str1 comes before str2 (ASCII sorting)
if [[ "$str1" < "$str2" ]]; then
    echo "'$str1' comes before '$str2' alphabetically."
fi


echo -e "\n--- 3. Checking for Empty or Null Strings ---"
# -z checks if a string is empty (zero length)
if [[ -z "$empty_str" ]]; then
    echo "The string is empty."
fi

# -n checks if a string is NOT empty (non-zero length)
if [[ -n "$str1" ]]; then
    echo "'$str1' is not empty."
fi


echo -e "\n--- 4. Pattern / Substring Matching ---"
# Use * wildcard to check if a string contains a word
phrase="The quick brown fox"
if [[ "$phrase" == *"brown"* ]]; then
    echo "The phrase contains the word 'brown'."
fi
