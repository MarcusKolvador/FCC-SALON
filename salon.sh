#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t -A -c"

SERVICES=$($PSQL "SELECT service_id, name FROM services")
SERVICE_IDS=$($PSQL "SELECT service_id FROM services")

ASK() {
  echo "$SERVICES" | sed 's/|/) /g'
  echo Which service?
  read SERVICE_ID_SELECTED
}

CHECK_VALID_SERVICE() {
  for id in $SERVICE_IDS; do
    if [[ $SERVICE_ID_SELECTED == $id ]]; then
      VALID=true
      break
    fi
  done
}

VALID=false

while [[ $VALID == false ]]; do
  ASK
  CHECK_VALID_SERVICE
done

echo What is your phone number?
read CUSTOMER_PHONE

CHECK_CUSTOMER_EXIST=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

if [[ -z $CHECK_CUSTOMER_EXIST ]]; then
  echo What is your name?
  read CUSTOMER_NAME

  INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(phone, name) VALUES('$CUSTOMER_PHONE','$CUSTOMER_NAME')")
else
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")

fi



CUSTOMER_ID=$($PSQL "SELECT customer_id from CUSTOMERS where phone='$CUSTOMER_PHONE'")

echo What time?
read SERVICE_TIME

INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."