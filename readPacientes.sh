#!/bin/bash
timer=0
while [ $timer -eq 0 ];
do
while read nombre apellido edad dni tiempo prioridad
do
if [ $prioridad -gt 1 ]; then
if [ $edad -lt 20 ]; then
if [ $tiempo -gt 1800 ]; then
prioridad=$((prioridad - 1))
fi
fi
if [ $edad -gt 99 ]; then
if [ $prioridad -gt 2 ]; then
prioridad=2
fi
fi
fi
echo $nombre $apellido $edad $dni $tiempo $prioridad
done < pacientes.txt > pantalla.txt
urgentes=$(grep " 1$" pantalla.txt | wc -l)
if [ $urgentes -eq 0 ]; then
rm -f urgentes.txt
fi
if [ $urgentes -gt 3 ] || [ -f urgentes.txt ]; then
grep " 1$" pantalla.txt > urgentes.txt
clear
cat urgentes.txt
else
clear
sort -k 6 -n pantalla.txt
fi
echo -e "------------------------"
echo -e "press any key to exit"
if read -t 2 -n 1; then
break;
fi
done
