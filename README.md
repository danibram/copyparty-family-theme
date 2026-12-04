# Archivos para Copyparty

Tema claro en español para [Copyparty](https://github.com/9001/copyparty). Añade iconos por tipo de archivo, fechas legibles, una barra de descarga para la selección y una vista adaptada a móviles. Usa los controles de Copyparty para navegar, subir archivos y crear enlaces.

Probado con Copyparty 1.20.26.

## Capturas

![Vista de escritorio de Archivos, con el árbol de carpetas a la izquierda y la lista de archivos a la derecha](screenshots/escritorio.jpg)

<details>
<summary>Ver la vista móvil</summary>

<img src="screenshots/movil.jpg" width="320" alt="Vista móvil de Archivos, con la lista de archivos y la barra de descarga al pie">

</details>

## Probar en local

Descarga `copyparty-sfx.py` de la [versión 1.20.26](https://github.com/9001/copyparty/releases/tag/v1.20.26) y ejecuta este comando con Python 3 instalado.

```sh
bash preview.sh /ruta/a/copyparty-sfx.py
```

Abre <http://127.0.0.1:3929/>. El script crea archivos de ejemplo y muestra las credenciales temporales de dos cuentas, una de administración y otra de solo lectura. Pulsa Ctrl+C para cerrar la demo y borrar los datos temporales.

## Instalar en Copyparty

Los pasos siguientes suponen que Copyparty se sirve desde la raíz de su dominio. Activa el índice de archivos de Copyparty para usar la búsqueda por nombre. [Configuración del índice](https://github.com/9001/copyparty/blob/v1.20.26/README.md#file-indexing)

1. Crea un directorio para los recursos del tema. El proceso de Copyparty necesita acceso de lectura a ese directorio.

   ```sh
   mkdir -p ./theme-assets
   cat theme/icons.css theme/family.css > ./theme-assets/archivos.css
   cp theme/archivos.js theme/FONT-AWESOME-LICENSE.txt ./theme-assets/
   ```

2. Añade estas opciones a la sección `[global]` de tu configuración. Añade también el volumen `[/.theme]` y sustituye la ruta por la que ve el proceso de Copyparty.

   ```ini
   [global]
     lang: spa
     theme: 3
     ui-filesz: 7
     html-head-s: <link rel="stylesheet" href="/.theme/archivos.css?ce">
     js-browser: /.theme/archivos.js

   [/.theme]
     /ruta/absoluta/a/theme-assets
     accs:
       r: *
     flags:
       shr_who: no
   ```

3. Si quieres usar enlaces compartidos, añade `shr: /s` en `[global]`. Si tu proxy limita las rutas públicas, permite las peticiones GET y HEAD a `/.theme/archivos.css` y `/.theme/archivos.js`.
4. Reinicia Copyparty y vuelve a cargar la página.

El tema reserva los controles de organización y ajustes a la vista de administrador. Copyparty aplica los permisos de cada cuenta en el servidor.

## Créditos

Inspirado en [Sensible Copyparty Theme](https://github.com/shrinkin-minkin/sensible-copyparty-theme). Los iconos de Font Awesome Free 6.5.1 se incluyen como SVG en CSS y conservan su licencia CC BY 4.0. [Aviso de Font Awesome](theme/FONT-AWESOME-LICENSE.txt)
