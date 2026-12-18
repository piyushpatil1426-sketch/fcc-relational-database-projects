#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

escape_sql() {
  printf '%s' "${1//\'/\'\'}"
}

echo "Enter your username:"
while read -r USERNAME; do
  if [[ -z $USERNAME ]]; then
    echo "Username cannot be empty. Enter your username:"
    continue
  fi
  if (( ${#USERNAME} > 22 )); then
    echo "Username must be 22 characters or fewer. Enter your username:"
    continue
  fi
  break
done

if [[ -z ${USERNAME:-} ]]; then
  exit 1
fi

SAFE_USERNAME=$(escape_sql "$USERNAME")
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$SAFE_USERNAME';")

if [[ -z $USER_ID ]]; then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  USER_ID=$($PSQL "INSERT INTO users(username) VALUES('$SAFE_USERNAME') RETURNING user_id;" | awk 'NR==1 {print}')
else
  IFS="|" read -r GAMES_PLAYED BEST_GAME <<< "$($PSQL "SELECT COUNT(*), COALESCE(MIN(guesses), 0) FROM games WHERE user_id=$USER_ID;")"
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
NUMBER_OF_GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while read -r GUESS; do
  if [[ ! $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  NUMBER_OF_GUESSES=$(( NUMBER_OF_GUESSES + 1 ))

  if (( GUESS == SECRET_NUMBER )); then
    echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    $PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES);" >/dev/null
    break
  elif (( GUESS > SECRET_NUMBER )); then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done
