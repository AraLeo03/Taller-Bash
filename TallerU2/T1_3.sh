#!/bin/bash
#Escribe un script que reciba como argumento una palabra
#y el nombre de un archivo de texto. El programa 
#deberá eliminar del archivo todas las líneas en las 
#que se encuentre la palabra recibida. Si el script 
#no recibe ambos argumentos, deberá mostrar un error. 
#El comando sed puede utilizarse en la solución

PALABRA=$1
ARCHIVO=$2

if [[ $# -eq 2 ]]; then
    if [[ -f "$ARCHIVO" ]]; then
        #borra las lines que contengan la palabra
        sed -i "/"$PALABRA"/d" "$ARCHIVO"
    else
        echo "Error, no existe el archivo."
    fi
else
    echo "Error, se esperaban dos argumentos. <PALABRA> <ARCHIVO> "
fi
