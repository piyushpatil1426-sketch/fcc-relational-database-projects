#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

if [[ ! -f games.csv ]]; then
  echo "Error: games.csv not found in $(pwd)" >&2
  exit 1
fi

get_or_create_team() {
  local safe_name=${1//\'/\'\'}
  local team_id

  team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$safe_name';")
  if [[ -z $team_id ]]; then
    $PSQL "INSERT INTO teams(name) VALUES('$safe_name') ON CONFLICT (name) DO NOTHING;" >/dev/null
    team_id=$($PSQL "SELECT team_id FROM teams WHERE name='$safe_name';")
  fi
  printf '%s' "$team_id"
}

$PSQL "TRUNCATE TABLE games, teams;" >/dev/null

while IFS="," read -r YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS; do
  # Strip potential Windows CRLF from last column
  OPPONENT_GOALS=${OPPONENT_GOALS%$'\r'}

  # Skip header or blank lines
  if [[ -z $YEAR || $YEAR == "year" ]]; then
    continue
  fi

  WINNER_ID=$(get_or_create_team "$WINNER")
  OPPONENT_ID=$(get_or_create_team "$OPPONENT")
  SAFE_ROUND=${ROUND//\'/\'\'}

  $PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$SAFE_ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS);" >/dev/null
done < games.csv
