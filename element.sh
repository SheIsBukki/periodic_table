#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $1 ]]; then
  ELEMENT=$1
  GET_ELEMENT="$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements RIGHT JOIN properties USING (atomic_number) RIGHT JOIN types USING (type_id) WHERE '$ELEMENT' IN (symbol, name, atomic_number::text);")"

  if [[ -n $GET_ELEMENT ]]
    then
      echo "$GET_ELEMENT" | while IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT_CELSIUS BOLING_POINT_CELSIUS TYPE;
      do
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOLING_POINT_CELSIUS celsius."
      done
    else
      echo "I could not find that element in the database."
    fi
else
  echo "Please provide an element as an argument."
fi
