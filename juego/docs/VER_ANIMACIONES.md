# Carpetas y visor de animaciones

Abre mexiverso.yyp. En Activos > Sprites se encuentran Xkan, Mariachi, Enemigos, Jefes, NPC, Historia, Interfaz y Escenario, con carpetas numeradas. Los recursos antiguos de Xkan estan en Version_anterior; los actuales son spr_xkan_nuevo y spr_xkan_escalera. No se borran recursos compatibles.

Para ver movimiento: ejecuta el juego, llega al menu (Esc omite la introduccion) y pulsa F8. El visor usa las mismas imagenes del juego, sin volver a comprimirlas. Flechas izquierda/derecha cambian animacion, Espacio pausa, N avanza un fotograma, arriba/abajo ajustan zoom, F invierte y Esc vuelve al menu. Las secuencias de salto, ataque y derrota se repiten para inspeccion; durante el juego dependen de la fisica y los temporizadores. Los efectos del latigo y ondas musicales se generan en combate y no se representan en este visor de poses.

Sala: Rooms > 99_Herramientas > rm_visor_animaciones. Control: Objects > 99_Herramientas > obj_visor_animaciones.

Los atlas actuales siguen siendo imagenes con celdas; no son sprites separados por accion. El visor permite revisar esas acciones sin modificar las imagenes. Para editar el arte abre su sprite. Para modificar velocidades de reproduccion y comportamiento revisa los eventos Draw del personaje y scr_charro_boss. La organizacion visible en GameMaker usa carpetas virtuales; las rutas internas se conservan para no romper referencias.
