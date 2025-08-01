#!/bin/bash

BASE_URL="http://ceasacampinas.empresarial.ws/ae/principal/baixa.php"

for i in {1..5}; do
    FULL_URL="${BASE_URL}?file=rcee1%20$i&tipo=pdf"
    OUTPUT="semana_$i.pdf"
    wget -r "$FULL_URL" -O "$OUTPUT"

    if [ $? -eq 0 ]; then
        echo "salvamento com exito"
    else
        echo "erro no dowload"
    fi 
done
