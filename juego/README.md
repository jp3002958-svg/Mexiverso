# Mexiverso — proyecto GameMaker

Abre `mexiverso.yyp` de esta carpeta en GameMaker. Esta es la versión organizada que conserva el nivel editado, las animaciones, la música del Charro Negro y la canción del mariachi.

## Guías

- [Editar el nivel 1](docs/EDITAR_NIVEL_1.md)
- [Arquitectura y flujo](docs/ARQUITECTURA.md)
- [Sistemas y funciones](docs/SISTEMAS.md)
- [Inventario completo](docs/RECURSOS.md)
- [Pruebas y mantenimiento](docs/PRUEBAS.md)
- [Registro de esta reorganización](docs/CAMBIOS.md)

## Inicio rápido

1. Extrae el ZIP completo a una carpeta nueva y abre su archivo `.yyp`.
2. Para editar el mapa: **Rooms > 01_San_Lucero > Room1**.
3. Guarda y ejecuta una partida nueva para probar modificaciones del mapa.
4. No mezcles carpetas de recursos de distintas versiones.

## Controles

| Acción | Tecla |
|---|---|
| Moverse | A/D o flechas |
| Saltar / soltarse de escalera | Espacio |
| Escalar | W/S o arriba/abajo |
| Golpear | J / X |
| Piñata | Q |
| Invocar mariachi, tras obtener guitarrón | F |
| Interactuar / entrar a arena | E |
| Mapa / ficha de jefes | M / B con mapa abierto |
| Música | V |
| Pantalla completa | F11 |
| Reiniciar tras morir | R |
| Menú | Esc |

La primera arena es el Charro Negro. La canción del mariachi sustituye temporalmente la música de fondo. La narración tiene su propio audio.

## Estado de verificación

Compilado con el runtime GameMaker 2026.0.0.23, Windows VM. Verificados recursos y conservación de los datos de Room1. No se ha completado una partida de principio a fin después de esta reorganización; consulta la lista de pruebas.

Las notas antiguas están en `docs/archivo/` como historial y pueden describir versiones anteriores. Usa estas guías para la versión actual.

- [Presentaci�n y voces del Charro Negro](docs/VOZ_CHARRO.md)

- [Nueva intro con 27 ilustraciones](docs/INTRO_IMAGENES_NUEVAS.md)

- [Sonidos de los enemigos](docs/SONIDOS_ENEMIGOS.md)

- [El origen del Charro Negro: escena tras la victoria](docs/ORIGEN_CHARRO.md)

- [Charro mejorado y latigazo](docs/CHARRO_LATIGAZO.md)

- [Movimiento �gil y persecuci�n de enemigos](docs/MOVIMIENTO_Y_PERSECUCION.md)

- [Ver movimientos y carpetas de sprites](docs/VER_ANIMACIONES.md): F8 desde el menu.
