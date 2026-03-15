#!/bin/bash
#Escribir un script llamado “borrar_seguro”, el cual creará una copia 
#de un solo archivo antes de borrarlo. Los pasos que deberá seguir el 
#script son:
#Aceptar un solo argumento de la línea de comandos. Caso contrario 
#deberá mostrar un mensaje de error. 
#Crear un directorio llamado: “borrar_seguro_basura” en caso de 
#que no exista.
#Copiar el archivo indicado como argumento al directorio  
#“borrar_seguro_basura” y proceder a borrar el archivo del directorio actual.

ARCHIVO=$1
PAPELERA="$HOME/borrar_seguro_basura"

if [[ $# -eq 1 ]]; then
    if [[ -f "$ARCHIVO" ]]; then
        if [[ ! -d "$PAPELERA" ]]; then
            echo "Creando directorio borrar_seguro_basura"
            mkdir -p "$PAPELERA"
        fi
        #Ejecutar segundo mando solo si no hubo error en el primero,
        #si falla, ejecutar lo de despues de ||
        cp "$ARCHIVO" "$PAPELERA" && rm "$ARCHIVO" || echo "Error al copiar."
        echo "Archivo enviado a papelera."
    else
        echo "Error, el archivo no existe."
    fi          
else
    echo "Error, Se esperaba un argumento."
fi