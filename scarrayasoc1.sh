#!/bin/bash
declare -A colores
for color in "$@"; do
	read -p "introduce el valor del color $color: " hex
	colores["$color"]="$hex"
done
echo "colores guardados:"
for c in "${!colores[@]}"; do
	echo "$c -- ${colores[$c]}"
done
echo "selecciona los colores para la pagina web:"
read -p "color de fondo de la pagina: " fondo_pagina
read -p "color del parrafo: " fondo_div
read -p "color del texto: " color_texto
for c in "$fondo_pagina" "$fondo_div" "$color_texto"; do
        if [ -z "${colores[$c]}" ]; then
        echo "error, no has introducido el color '$c'"
        exit 1
fi
done
ip_local=$(hostname -i | awk '{print $1}')
nombre="./www/index.html"
cat > "$nombre" <<EOF
<!DOCTYPE html>
<html lang="es">
<head>
        <meta charset="UTF-8">
        <title>mi pagina de colores</title>
        <style>
        body {
                background-color: #${colores[$fondo_pagina]};
                font-family: Arial, sans-serif;
        }
        div {
                background-color: #${colores[$fondo_div]};
                color: #${colores[$color_texto]};
                padding: 20px;
                border-radius: 10px;
                width: 60%;
                margin: 50px auto;
                text-align: center;
                box-shadow: 0 0 10px #ccc;
        }
        </style>
</head>
<body>
        <div>
                <h1>Bienvenido a mi página</h1>
                <p>Tu dirección IP es: <strong>$ip_local</strong></p>
                <p>Colores usados:</p>
                <ul>
                        <li>Fondo de página: $fondo_pagina (#${colores[$fondo_pagina]})</li>
                        <li>Fondo del div: $fondo_div (#${colores[$fondo_div]})</li>
                        <li>Color del texto: $color_texto (#${colores[$color_texto]})</li>
                </ul>
        </div>
</body>
</html>
EOF
echo "pagina generada correctamente: $nombre"
