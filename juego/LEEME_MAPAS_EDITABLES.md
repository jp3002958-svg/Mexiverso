# Campaña ampliada: mapas editables

Abre mexiverso.yyp en esta carpeta, no una copia anterior del juego.

| Nivel | Room | Ancho | Enemigos |
|---|---|---:|---:|
| San Lucero / Charro Negro | Room1 | 7168 | 9 |
| Canales / La Llorona | rm_barranca | 9216 | 12 |
| Bosque / Nahual | rm_templo | 11264 | 15 |
| Reino / Alebrije | rm_alebrijes | 13312 | 21 |

Las cuatro arenas de jefe conservan sus recursos y distribución independiente. Música, jefes, habilidades y dificultades se conservan.

Cada mapa tiene camino principal de piedra, rutas altas, monedas, guardados y salida. Todos los enemigos obligatorios empiezan en el camino principal. Las escaleras tienen apoyo y salida. Los edificios están separados de las plataformas.

Edita Terreno para bloques, Escaleras, Decoracion, Instances para enemigos, Objetos para monedas/NPC y Guardado_y_salida. Los bloques usan escala 0.5 sobre sprite de 64 (32 píxeles reales). Cuadrícula recomendada: 32. Conserva un jugador y un controlador.

M muestra el mapa de la sala y dónde quedan los enemigos. W/S: escaleras; Espacio: saltar; A/D: mover; J/X: golpe; Q: piñata; F: mariachi; E: hablar o entrar al arco.

Las partidas de la distribución anterior reinician en la entrada segura del nivel manteniendo sus monedas. Puedes iniciar una nueva partida para recorrer los cambios desde el principio.

Detalles: docs/MAPAS_AMPLIADOS.md. Comprobaciones: tools/validar_mapas.py y tools/validar_proyecto.py.
