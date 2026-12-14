# Contratos de los sistemas

Las funciones que leen variables sin prefijo trabajan en la instancia que las llama. No deben ejecutarse desde una instancia diferente sin `with`.

| Script | Contrato |
|---|---|
| scr_motion | mx_move(dx,dy): requiere vel_y y máscara; consulta obj_solid y excepción de salida de escalera |
| scr_combat | mx_hurt(amount,from): contexto obj_player; mx_enemy_hit(amount,direction,force,stun): contexto obj_enemy |
| scr_audio | mx_audio_start/update/stop: contexto obj_world; almacena level_music y mariachi_music |
| scr_camera | mx_camera_update: contexto obj_world, requiere cam creado |
| scr_campaign | Consultas de etapa/room/jefe; no crea instancias |
| scr_session | Guarda/carga/restaura; depende de jugador y estado global inicializados |
| scr_lucero_grid | Inicializa y lee el nivel editable; recopila sólidos, escaleras, guardados y enemigos |
| scr_terrain_render | mx_relief(material,x,y,w,h,shade): usar en dibujo; no crea terreno |

## Estado compartido

- mx_stage: etapa 0..3; mx_in_arena: contexto de arena; mx_boss_down: victoria local.
- mx_map / mx_map_boss: visualización del mapa.
- mx_grid_spans / mx_ladders / mx_checks: datos leídos del editor.
- mx_required_enemies / defeated: requisito de apertura y progreso.
- mx_resume: indica restauración pendiente; mx_carry_mariachi y mx_carry_coins transportan recursos a la arena.
- mx_music_muted: silencio de música durante la sesión; no cambia la narración.

## Audio

`snd_aventura_san_lucero`: tema del Charro Negro aportado por el usuario, en bucle, volumen 0.28. `snd_mariachi_invocado`: canción del mariachi, volumen 0.65, activa con obj_poder.kind=1 vivo. `snd_narracion_historia`: narración de la introducción. Conserva los nombres de recursos; cambia el archivo desde el editor de sonido o actualiza soundFile al importarlo.

Los canales de música pertenecen a obj_world y se detienen al salir de la room. La presencia del mariachi oculta temporalmente la música normal; su desaparición la recupera. V controla ambos canales de música.

## Combate y animación

Todos los ataques del jugador, piñata y mariachi llaman a mx_enemy_hit. Esta función asigna vida, retroceso, stun y hit_anim; el Draw de obj_enemy interpreta la reacción sin alterar la máscara. Los tipos comunes son guardián=0, alebrije=1 y calavera=2. Los jefes tienen otro significado de art_kind, documentado en Arquitectura.

La IA común persigue, comprueba suelo para saltar y prepara proyectiles. Las fases de lanzamiento están en ai_windup y ai_recover. El impacto interrumpe la preparación en enemigos comunes. Los patrones de jefe continúan en obj_enemy/Step_0.gml.

## Guardado

Archivo `mexiverso_leyendas_v3.json`, generado en el área de guardado de GameMaker. Esquema version=3, layout=6. Guarda etapa, arena, jugador, monedas, enemigos y progreso. No representa una copia del mapa: editar terreno es independiente; Continuar puede reponer enemigos de una partida anterior. No cambies el esquema sin adaptar mx_load_session y mx_restore_session.

## Convenciones

Prefijos: rm_ room; obj_ objeto; obj_ed_ pieza editable; spr_ sprite; snd_ audio; scr_ módulo; mx_ función; _ variable local. Room1 es un nombre heredado conservado. Usa unidades del mundo para colisiones y coordenadas GUI para interfaz. No añadas lógica de daño en Draw.
