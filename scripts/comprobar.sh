#!/usr/bin/env bash
set -e

echo "Comprobar que index.html contiene datos"
if [[ -s sitio/index.html ]]; then
	echo "Se ha encontrado el archivo .html"
else
	echo "No se ha encontrado el archivo .html"
	exit 1
fi

echo "Comprobar que estilos.css contiene datos"
if [[ -s sitio/estilos.css ]]; then
	echo "Se ha encontrado el archivo .css"
else
	echo "No se ha encontrado el archivo .css"
	exit 1
fi

echo "Comprobar el enlace a estilos.css"
if grep -F 'href="estilos.css"' sitio/index.html; then
	echo "Se ha encontrado la referencia al estilo.css"
else
	echo "No se ha encontrado la referencia al estilo.css"
	exit 1
fi
