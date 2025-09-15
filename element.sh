#!/bin/bash

# Script para consultar elementos de la tabla periódica
# Uso: ./element.sh [atomic_number|symbol|name]

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Verificar si se proporcionó un argumento
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

ARGUMENT=$1

# Determinar el tipo de argumento y construir la consulta apropiada
if [[ $ARGUMENT =~ ^[0-9]+$ ]]
then
  # Es un número atómico
  CONDITION="e.atomic_number = $ARGUMENT"
elif [[ ${#ARGUMENT} -le 2 ]] && [[ $ARGUMENT =~ ^[A-Z][a-z]?$ ]]
then
  # Es un símbolo (1-2 caracteres, primera mayúscula)
  CONDITION="e.symbol = '$ARGUMENT'"
else
  # Es un nombre (capitalizar primera letra para consistencia)
  ARGUMENT=$(echo "$ARGUMENT" | sed 's/\b\w/\U&/g')
  CONDITION="e.name = '$ARGUMENT'"
fi

# Ejecutar consulta
ELEMENT_INFO=$($PSQL "
SELECT 
  e.atomic_number,
  e.symbol,
  e.name,
  p.atomic_mass,
  p.melting_point_celsius,
  p.boiling_point_celsius,
  t.type
FROM elements e
JOIN properties p ON e.atomic_number = p.atomic_number
JOIN types t ON p.type_id = t.type_id
WHERE $CONDITION;
")

# Verificar si se encontró el elemento
if [[ -z $ELEMENT_INFO ]]
then
  echo "I could not find that element in the database."
else
  # Procesar y mostrar la información
  echo "$ELEMENT_INFO" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME MASS MELTING BOILING TYPE
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  done
fi

#commit 1: fix
#commit 2: feat
#commir 3: refactor
#commit 4: chore
#commit 5: test