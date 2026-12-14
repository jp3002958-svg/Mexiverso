# Mexiverso: El paso del alba
Prototipo original para GameMaker 2026 LTS. Abre mexiverso.yyp y pulsa F5.

## Controles
- A/D o flechas: caminar.
- Espacio, W o flecha arriba: saltar. Suelta antes para un salto corto.
- J o X: golpe frontal; acércate y mira hacia el enemigo.
- R: reiniciar en cualquier momento, tras muerte o victoria.

Derrota a los cinco guardianes y llega al arco de la derecha. Tienes cinco puntos de vida. Cada enemigo resiste tres golpes. La bandera verde recupera vida una vez y fija el regreso si caes; caer cuesta un punto de vida. Hay invulnerabilidad breve al recibir daño. Las plataformas son sólidas.

## Recursos
Room1 conservada y convertida en nivel inicial de 2960 x 800.
Sprites: spr_player, spr_enemy y spr_block (PNG originales geométricos).
Objetos: obj_world (nivel, cámara, paisaje, HUD), obj_player, obj_enemy, obj_solid.
Script: scr_motion (colisión por subpasos y daño).
Sin recursos, música, personajes o textos de otros juegos. Sin dependencias externas en ejecución.
