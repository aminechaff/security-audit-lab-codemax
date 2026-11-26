#!/bin/sh

URL="http://10.40.0.10/login.php"
DUREE=15
FIN=$(( $(date +%s) + DUREE ))
TOTAL=0

echo "Début du test HTTP"

while [ "$(date +%s)" -lt "$FIN" ]; do
    for i in $(seq 1 20); do
        curl -s -o /dev/null --max-time 3 "$URL" &
        TOTAL=$((TOTAL + 1))
    done

    wait
done

echo "Fin du test"
echo "Requêtes lancées : $TOTAL"