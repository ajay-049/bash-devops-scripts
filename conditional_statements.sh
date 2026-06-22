#!/bin/bash

# Prompt user for marks
read -p "Enter the marks obtained (0-100): " marks
if [[ "$marks" -ge 90 ]]
then
        echo "Grade: A"
elif [[ "$marks" -ge 80 ]]
then 
        echo "Grade: B"
elif [[ "$marks" -ge 70 ]]
then 
        echo "Grade: C"
elif [[ "$marks" -ge 60 ]]
then 
        echo "Grade: D"
else
    echo "Grade: F"
fi

 
 