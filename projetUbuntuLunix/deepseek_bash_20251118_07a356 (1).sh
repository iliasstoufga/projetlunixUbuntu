#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    echo $(ls -1 | wc -l)
}

function check_guess {
    local actual_count=$1
    local guess=$2
    
    if [[ $guess -lt $actual_count ]]
    then
        echo "Too low!"
        return 1
    elif [[ $guess -gt $actual_count ]]
    then
        echo "Too high!"
        return 1
    else
        echo "Congratulations! You guessed correctly!"
        return 0
    fi
}

function guessing_game {
    local file_count=$(count_files)
    local correct_guess=0
    local user_guess
    
    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"
    
    while [[ $correct_guess -eq 0 ]]
    do
        read -p "Enter your guess: " user_guess
        
        if ! [[ "$user_guess" =~ ^[0-9]+$ ]]
        then
            echo "Please enter a valid number."
            continue
        fi
        
        if check_guess $file_count $user_guess
        then
            correct_guess=1
        fi
    done
}

guessing_game