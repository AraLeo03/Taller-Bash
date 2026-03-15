#!/bin/bash
#Escribe un script que verifique la seguridad de contraseñas. 
#El script deberá recibir en la línea de comandos la 
#contraseña que se quiere verificar. Una contraseña 
#segura debe tener todas las siguientes características:
#Debe tener una longitud de al menos 8 caracteres.
#Debe tener letras y números.
#Debe tener letras mayúsculas y minúsculas.
#En caso de no cumplir con alguna de las características, 
#el script deberá indicar qué característica no cumple la contraseña.

CONTRASENA=$1

TAMANO=0
ALFANUM=0
MAYMIN=0

if [[ $# -eq 1 ]]; then
    if [[ ${#CONTRASENA} -ge 8 ]]; then
        TAMANO=1
    fi
    if [[ $CONTRASENA =~ [A-Z] && $CONTRASENA =~ [a-z] ]]; then
        MAYMIN=1
    fi
    if [[ $CONTRASENA =~ [0-9] && $CONTRASENA =~ [A-Za-z] ]]; then
        ALFANUM=1
    fi

    if [[ $TAMANO -eq 0 ]]; then
        echo "Debe tener al menos 8 caracteres. "
    fi
    if [[ $ALFANUM -eq 0 ]]; then
       echo "Debe tener letras y numeros. "
    fi
    if [[ $MAYMIN -eq 0 ]]; then
        echo "Debe contener mayusculas y minusculas. "
    fi
    
    if [[ $TAMANO -eq 1 && $ALFANUM -eq 1 && $MAYMIN -eq 1 ]]; then
        echo "La contrasena es valida. :)"
    fi
else
    echo "Error, se esperaba un argumento."
fi