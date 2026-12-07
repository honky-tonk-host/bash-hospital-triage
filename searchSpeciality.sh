#!/bin/bash
#

otra=0
while [ $otra -eq 0 ];
do


echo "Search Especialidad"

read especialidad

grep " $especialidad$" pacientes_esp.txt |sort -k6 -n

echo "another query 1-yes 2-no ??"

read resp

if [ $resp -eq 2 ]; then
otra=1
fi


done
