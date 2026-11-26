
#!/bin/bash
# guessinggame.sh : guess the number of files in the current directory

# Function that returns the number of files in the current directory
count_files() {
    ls -1 | wc -l | tr -d ' '
}

nb_files=$(count_files)
answer=-1

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

while [[ $answer -ne $nb_files ]]
do
    read -p "Enter your guess: " answer

    if ! [[ "$answer" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a positive whole number."
        answer=-1
    else
        answer=$((10#$answer))
        if [[ $answer -lt $nb_files ]]
        then
            echo "Too low! Try again."
        elif [[ $answer -gt $nb_files ]]
        then
            echo "Too high! Try again."
        fi
    fi
done

echo "Congratulations! You guessed right: there are $nb_files files."
