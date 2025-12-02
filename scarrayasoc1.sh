#!/bin/bash
<<<<<<< HEAD
#!/bin/bash
if [ $# -ne 1 ]; then
       echo "uso: $0 <fichero_colores>"
       exit 1
fi
fichero=$1
if [ ! -f "$fichero" ]; then
       echo "el fichero '$fichero' no existe"
       exit 1
fi
declare -A colores
while IFS=":" read -r color valor; do
       [ -z "$color" ] && continue
       colores["$color"]=$valor
done < "$fichero"

echo "colores guardados:"
for c in "${!colores[@]}"; do
       echo "$c -- ${colores[$c]}"
=======
if [[ $# -lt 1 ]]; then
    echo "uso: $0 color1 [color2 ...]"
    exit 1
fi
declare -A colores
echo "has pasado $# colores"
for color in "$@"; do
    read -p "introduce el hexadecimal para $color: " hex
    colores["$color"]="$hex"
done
echo "colores guardados:"
for c in "${!colores[@]}"; do
	echo " - $c"
>>>>>>> main
done
echo "selecciona los colores para la pagina web: "
read -p "color de fondo de la pagina: " fondo_pagina
read -p "color del parrafo: " fondo_div
read -p "color del texto: " color_texto
<<<<<<< HEAD
read -p "pon la ruta de la imagen que quieres poner: " imagen
if [ ! -f "$imagen" ]; then
       echo "no existe la foto $imagen"
       exit 1
fi

cp "$imagen" ./www/
imagen_html=$(basename "$imagen")
for c in "$fondo_pagina" "$fondo_div" "$color_texto"; do
       if [ -z "${colores[$c]}" ]; then
       echo "error, no has introducido el color '$c'"
       exit 1
fi
done
=======
>>>>>>> main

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
			<img src="$imagen" alt="foto" style="max-width:400px;border-radius:10px;margin-bottom:20px;">
                </ul>
		<img src="$imagen_html" width="500" height="500">
        </div>
</body>
</html>
EOF
echo "pagina generada correctamente: $nombre"
