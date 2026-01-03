#!/bin/bash

# Function to count the number of files in the current directory
count_files() {
    local count=$(ls -1 | wc -l)
    echo $count
}

# Function to get user's guess
get_guess() {
    echo "How many files are in the current directory?"
    read guess
    echo $guess
}

# Main game function
play_game() {
    local correct_count=$(count_files)
    local user_guess=-1
    
    echo "Welcome to the Guessing Game!"
    echo "Try to guess how many files are in the current directory."
    echo ""
    
    # Loop until the user guesses correctly
    while [[ $user_guess -ne $correct_count ]]
    do
        user_guess=$(get_guess)
        
        # Check if the guess is correct
        if [[ $user_guess -eq $correct_count ]]
        then
            echo "Congratulations! You guessed the correct number of files!"
        elif [[ $user_guess -lt $correct_count ]]
        then
            echo "Your guess is too low. Try again!"
            echo ""
        else
            echo "Your guess is too high. Try again!"
            echo ""
        fi
    done
}

# Run the game
play_game
