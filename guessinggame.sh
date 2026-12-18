
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Store the correct number of files
correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the user's guess
guess=0

# Continue until the correct answer is found
while [[ $guess -ne $correct ]]
do
    read -p "Enter your guess: " guess

    # Check if the input is a number
    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
        guess=0
    elif [[ $guess -lt $correct ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $guess -gt $correct ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly!"
    fi
done

echo "Game over. Thank you for playing!"
