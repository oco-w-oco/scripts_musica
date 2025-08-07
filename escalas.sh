#!/bin/bash

NOTAS_SOSTENIDOS=(C C# D D# E F F# G G# A A# B)
NOTAS_BEMOLES=(C Db D Eb E F Gb G Ab A Bb B)
TONALIDADES_BEMOLES=(F Bb Eb Ab Db Gb Cb)

ESCALA_MAYOR=(2 2 1 2 2 2 1)
ESCALA_MENOR=(2 1 2 2 1 2 2)

usar_bemoles(){
	local tonalidad=$1
	for nota in "${TONALIDADES_BEMOLES[@]}"; do
		if [[ "$nota" == "$tonalidad" ]]; then
			return 0
		fi
	done
	return 1
	}

read -p "Introduce nota: " nota_raiz

echo "Elige tipo escala"

select tipo_escala in "mayor" "menor"; do
	case $tipo_escala in
		mayor|menor)
			break
			;;
		*)
			echo "come ano"
			;;
	esac
done

if usar_bemoles "$nota_raiz"; then
	notas=("${NOTAS_BEMOLES[@]}")
else
	notas=("${NOTAS_SOSTENIDOS[@]}")
fi

#Seleccionar escala
if [[ "$tipo_escala" == "mayor" ]]; then
	intervalos=("${ESCALA_MAYOR[@]}")
elif [[ "$tipo_escala" == "menor" ]]; then
	intervalos=("${ESCALA_MENOR[@]}")
else
	echo "loko tas ekibokao, come ano"
	exit 1
fi


#buscar el indice de la nota raiz

idx=-1
for i in "${!notas[@]}"; do
	if [[ "${notas[i]}" == "$nota_raiz" ]]; then
		idx=$i
		break

	fi
done

if [[ $idx -eq -1 ]]; then
	echo "Nota no valida comeano"
	exit 1
fi

#construir escala a partir del idx
escala=("${notas[$idx]}")


for paso in "${intervalos[@]}"; do
	idx=$(( (idx + paso) % 12 ))
	escala+=("${notas[$idx]}")
done

echo "Escala $nota_raiz $tipo_escala: ${escala[*]}"











