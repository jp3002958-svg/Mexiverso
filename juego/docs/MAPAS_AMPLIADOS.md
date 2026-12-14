# Mapas ampliados y editables

Los cuatro niveles se han reconstruido con tamaño creciente: 7168, 9216, 11264 y 13312 píxeles de ancho. Cada uno tiene un camino principal continuo de piedra y circuitos superiores opcionales con monedas. Las arenas de los jefes conservan su diseño independiente.

Casas, mercados, árboles, columnas, NPC, enemigos y guardados se apoyan en el suelo a y=704. Bloques visibles y colisiones miden 32x32. Las escaleras son objetos separados, con apoyo inferior y salida superior. Las plataformas más bajas dejan 96 píxeles libres bajo su cara inferior. No hay enemigos obligatorios en rutas inaccesibles.

En GameMaker abre Rooms: Room1, rm_barranca, rm_templo o rm_alebrijes. Edita Terreno para bloques, Escaleras para escaleras, Decoracion para edificios y vegetación, Instances para enemigos y Objetos para monedas/NPC. Para bloques de 32 usa escala 0.5 del sprite de 64. Mantén libre el espacio de salida de cada escalera. M muestra el mapa real de la sala.

Las partidas anteriores conservan monedas y reinician la posición en la entrada segura del nivel al detectar la nueva distribución. La copia de las salas anteriores se conserva fuera del proyecto en work/mapas_antes_ampliacion.zip.

Validación automatizada de geometría: recorrido principal, apoyos, colisiones, escaleras, accesibilidad por conexiones y duplicados. La compilación y estas comprobaciones no sustituyen una partida completa en todas las dificultades.

## Resultado de revisión

Los cuatro mapas abrieron en una copia de prueba. Se revisó el mapa M y se corrigió el margen transparente de casas, mercados, árboles, columnas, antorchas y portales para apoyar la base visible. Validación geométrica y estructural sin errores; compilación de GameMaker completada. No se ha jugado la campaña entera ni todas las dificultades.
