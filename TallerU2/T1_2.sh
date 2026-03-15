#!/bin/bash
#Escribe un script que reciba “n” números en la línea 
#de comandos y muestre el producto de todos ellos. 
#Si el script no recibe al menos dos números, 
#deberá mostrar un mensaje de error.

RESULTADO=1

if [[ $# -ge 2 ]]; then
    for i in "$@"; do
        RESULTADO=$((RESULTADO * i))
    done
    echo "El producto es: $RESULTADO"
else
    echo "Error, se esperaban al menos dos numeros."
fi