#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

escape_sql() {
  printf '%s' "${1//\'/\'\'}"
}

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

MAIN_MENU() {
  local prompt_msg=${1:-}
  local available_services service_id name service_id_selected service_name

  while true; do
    if [[ -n $prompt_msg ]]; then
      echo -e "\n$prompt_msg"
    fi

    available_services=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")
    while IFS="|" read -r service_id name; do
      [[ -n $service_id ]] && echo "$service_id) $name"
    done <<< "$available_services"

    if ! read -r service_id_selected; then
      return 1
    fi

    if [[ ! $service_id_selected =~ ^[0-9]+$ ]] || (( ${#service_id_selected} > 9 )); then
      prompt_msg="I could not find that service. What would you like today?"
      continue
    fi

    service_name=$($PSQL "SELECT name FROM services WHERE service_id = $service_id_selected;")
    if [[ -z $service_name ]]; then
      prompt_msg="I could not find that service. What would you like today?"
      continue
    fi

    break
  done

  echo -e "\nWhat's your phone number?"
  while read -r CUSTOMER_PHONE; do
    [[ -n $CUSTOMER_PHONE ]] && break
    echo "Please enter a valid phone number:"
  done
  [[ -z ${CUSTOMER_PHONE:-} ]] && return 1

  local safe_phone
  safe_phone=$(escape_sql "$CUSTOMER_PHONE")
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$safe_phone';")

  if [[ -z $CUSTOMER_NAME ]]; then
    echo -e "\nI don't have a record for that phone number, what's your name?"
    while read -r CUSTOMER_NAME; do
      [[ -n $CUSTOMER_NAME ]] && break
      echo "Please enter your name:"
    done
    [[ -z ${CUSTOMER_NAME:-} ]] && return 1

    local safe_name
    safe_name=$(escape_sql "$CUSTOMER_NAME")
    if ! $PSQL "INSERT INTO customers(name, phone) VALUES('$safe_name', '$safe_phone');" >/dev/null; then
      echo "Could not save customer record." >&2
      return 1
    fi
  fi

  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$safe_phone';")
  if [[ -z $CUSTOMER_ID ]]; then
    echo "Could not retrieve customer ID." >&2
    return 1
  fi

  echo -e "\nWhat time would you like your $service_name, $CUSTOMER_NAME?"
  while read -r SERVICE_TIME; do
    [[ -n $SERVICE_TIME ]] && break
    echo "Please enter a valid appointment time:"
  done
  [[ -z ${SERVICE_TIME:-} ]] && return 1

  local safe_time
  safe_time=$(escape_sql "$SERVICE_TIME")
  if ! $PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $service_id_selected, '$safe_time');" >/dev/null; then
    echo "Could not schedule appointment." >&2
    return 1
  fi

  echo -e "\nI have put you down for a $service_name at $SERVICE_TIME, $CUSTOMER_NAME."
}

MAIN_MENU
