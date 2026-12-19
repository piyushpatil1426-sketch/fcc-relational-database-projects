#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]; then
  echo "Please provide an element as an argument."
  exit 0
fi

BASE_QUERY="SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
            FROM elements e
            JOIN properties p ON e.atomic_number = p.atomic_number
            JOIN types t ON p.type_id = t.type_id"

if [[ $1 =~ ^[0-9]+$ ]] && (( ${#1} <= 9 )); then
  ELEMENT_DATA=$($PSQL "$BASE_QUERY WHERE e.atomic_number = $1;")
else
  SAFE_ARG=${1//\'/\'\'}
  ELEMENT_DATA=$($PSQL "$BASE_QUERY WHERE LOWER(e.symbol) = LOWER('$SAFE_ARG') OR LOWER(e.name) = LOWER('$SAFE_ARG');")
fi

if [[ -z $ELEMENT_DATA ]]; then
  echo "I could not find that element in the database."
  exit 0
fi

while IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING; do
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
done <<< "$ELEMENT_DATA"
