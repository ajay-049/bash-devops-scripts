#!/bin/bash
read -p "Enter first number: " num1
read -p "Enter second number: " num2
read -p "Enter operation (+, -, *, /): " op

# Removed the extra "Result: " echo here to make the output cleaner

case $op in
    +)
        echo "Result: $num1 + $num2 = $((num1 + num2))"
        ;;
    -)          
        echo "Result: $num1 - $num2 = $((num1 - num2))"
        ;;
    \*) # FIXED: Escaped the asterisk so it matches literal multiplication
        echo "Result: $num1 * $num2 = $((num1 * num2))"
        ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Error: Division by zero is not allowed."
        else
            # Note: Bash arithmetic $(( )) only does integer division (e.g., 5/2 = 2)
            echo "Result: $num1 / $num2 = $((num1 / num2))"
        fi
        ;;
    *) # This wildcard now correctly catches all invalid inputs
        echo "Error: Invalid operation. Please use +, -, *, or /."
        ;;
esac
