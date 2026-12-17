#!/usr/bin/env bash

KLAIDA=0

tikrinti() {
    minutes="$1"
    laukiamas="$2"
    gautas=$(./kaina.sh "$minutes")
    kodas=$?

    if [[ "$gautas" != "$laukiamas" || $kodas -ne 0 ]]; then
        echo "KLAIDA: $minutes min. Laukta: $laukiamas, gauta: $gautas"
        KLAIDA=1
    else
        echo "OK: $minutes min. = $gautas EUR"
    fi
}

tikrinti 0 0
tikrinti 30 0
tikrinti 31 2
tikrinti 120 2
tikrinti 121 5

pranesimas=$(./kaina.sh 2>&1 >/dev/null)
kodas=$?

if [[ $kodas -ne 2 || -z "$pranesimas" ]]; then
    echo "KLAIDA: be argumento"
    KLAIDA=1
else
    echo "OK: be argumento"
fi

if [[ $KLAIDA -ne 0 ]]; then
    exit 1
fi

echo "Kainos patikros pavyko"
exit 0