#!/bin/bash
#Escribe un script que reciba como argumento el 
#nombre de un archivo de texto. El script mostrará 
#todas las palabras que aparecen en el archivo, 
#así como el número de veces que aparecen. El 
#comando awk puede utilizarse en la solución. 

ARCHIVO=$1

if [[ $# -eq 1 ]]; then
    if [[ -f "$ARCHIVO" ]]; then
        #Recorre todas las lineas del archivo separando las palabras
        #en una sola columna, despues se ordenan y se cuentan con uniq
        awk '{for(i=1;i<=NF;i++) print $i}' "$ARCHIVO" | sort | uniq -c
    else
        echo "Error, no existe el archivo."
    fi
else
    echo "Error, se esperaba un archivo."
fi