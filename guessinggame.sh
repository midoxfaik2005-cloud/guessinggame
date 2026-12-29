#!/usr/bin/env bash

# Count regular files in the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Keep asking until the user guesses correctly.
play_game() {
    local total
    local guess

    total=$(count_files)
    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true; do
        read -r -p "Your guess: " guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid whole number."
        elif (( guess < total )); then
            echo "Too low. Try again."
        elif (( guess > total )); then
            echo "Too high. Try again."
        else
            echo "Congratulations! Your guess is correct."
            break
        fi
    done
}

# Start the game.
play_game
