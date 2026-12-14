# Mexiverso · Raíces de una leyenda

![Panorama de Mexiverso](materiales/web/panorama.png)

Aventura de acción y plataformas 2D creada en GameMaker. Xkán busca las páginas de un códice con la ayuda de Ixtli. Cada una de las cuatro rutas termina en un duelo contra una leyenda.

## Equipo de desarrollo

Mexiverso es un proyecto en equipo. Cada integrante aportó una parte de la experiencia de juego.

| Integrante | Área | Aportación |
|---|---|---|
| Alexander Gamaliel Velenzuela | Arte 2D | Creó los sprites del juego. |
| Hanniel Alberto Mercado | Audio | Buscó y seleccionó los recursos sonoros del juego. |
| Jesús Humberto Robles Loredo | Programación y pruebas | Programó los scripts en GML, coordinó el desarrollo general y realizó pruebas de jugabilidad. |

[Ver los créditos, los recursos de cada área y la guía de pruebas](CREDITOS.md)

## Jugar

En [Releases](https://github.com/jp3002958-svg/Mexiverso/releases/tag/v0.1.0) elige el archivo de tu plataforma. Para comprobar la integridad compara su huella SHA-256 con la de SHA256SUMS.txt.

- **Windows x64**. Extrae todo el ZIP y abre Mexiverso.exe. Conserva data.win junto al ejecutable.
- **Android ARM64**. Instala el [APK firmado 1.0.1](https://github.com/jp3002958-svg/Mexiverso/releases/download/v0.1.0/Mexiverso-Android-arm64.apk) y juega en horizontal. La interfaz táctil admite varios dedos.

| Acción | Teclado |
|---|---|
| Moverse y subir o bajar | A, D y W, S |
| Saltar y golpear | Espacio y J |
| Lanzar piñata e invocar al mariachi | Q y F |
| Usar la puerta y consultar el mapa | E y M |

## Abrir el proyecto

Abre [mexiverso.yyp](juego/mexiverso.yyp) con GameMaker LTS 2026. La compilación de referencia usa el runtime 2026.0.0.23 y VM. Selecciona Windows para probar con F5. Para Android configura el SDK, el JDK y una firma propia fuera del repositorio. Las actualizaciones sobre una instalación existente requieren la misma firma.

| Sala editable | Jefe | Arena |
|---|---|---|
| Room1 | Charro Negro | rm_arena_charro |
| rm_barranca | La Llorona | rm_arena_llorona |
| rm_templo | El Nahual | rm_arena_nahual |
| rm_alebrijes | Alebrije Ancestral | rm_arena_alebrije |

## Organización

- [Guía del proyecto](juego/README.md), [arquitectura](juego/docs/ARQUITECTURA.md) y [mapas](juego/LEEME_MAPAS_EDITABLES.md).
- [Objetos](juego/objects), [scripts GML](juego/scripts), [sprites](juego/sprites), [sonidos](juego/sounds) y [arte fuente](juego/arte_fuente).
- [Exposición interactiva](materiales/Mexiverso-Exposicion.html), [PowerPoint](materiales/Mexiverso%20presentacion%20ilustrada.pptx) y [web](materiales/web/index.html). Descarga el repositorio y abre los HTML en un navegador.

Desde juego/ ejecuta los validadores con Python 3.

~~~sh
python tools/validar_proyecto.py
python tools/validar_mapas.py
~~~

## Estado de la versión 0.1.0

**Actualización de Android 1.0.1.** Esta compilación reduce los textos y el panel de mensajes. Agrupa el dibujo de las piedras por columnas cercanas a la cámara y limita las consultas para la sombra del jugador. La versión de Windows se conserva sin cambios.

Versión de prueba con compensación de pasos de movimiento y botones táctiles redistribuidos. Windows compiló, pero el ejecutor local presentó un error de DLL. La firma Android se verificó. Queda pendiente la prueba en un teléfono físico.

Mantén el repositorio privado hasta revisar los derechos de distribución de música, voces e ilustraciones. Los recursos de terceros conservan sus licencias originales.


