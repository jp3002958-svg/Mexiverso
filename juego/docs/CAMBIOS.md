# Reorganización — 30 de octubre de 2026

- 116 recursos clasificados en 37 carpetas del navegador.
- Extraídos scr_audio, scr_camera, scr_campaign, scr_combat y scr_terrain_render.
- Centralizadas consultas de campaña usadas por salidas, carga, creación de jefes y HUD.
- Conservadas rooms, instancias, nombres de recursos, máscaras, controles y archivos de guardado.
- Notas previas trasladadas a docs/archivo; README y guías actuales en docs.
- Conservada la música del Charro Negro y el Charro como primer jefe, además de la canción del mariachi.
- Permanecen módulos grandes en eventos de IA, intro, menú y creación de regiones; esta entrega mejora la separación sin reescribir por completo el motor.

## Fondo de ciudad del Charro Negro

Nuevo panorama original pixel art para Room1; desplazamiento proporcional sin repeticiones, aspecto conservado y filtrado desactivado. Cuevas y geometria jugable sin cambios. Fuente PNG en arte_fuente/Ciudad_del_Charro_Negro.png. Generado con herramienta integrada imagegen; prompt en docs/PROMPT_CIUDAD.txt.

## Movimiento mas agil

Velocidad horizontal de Xkan: 4.2 a 5.2 pixeles por paso (aproximadamente 24% mas). Animacion de carrera: un frame cada 4 pasos en lugar de 5. Conservadas gravedad, altura del salto y velocidad de escalera; el salto alcanza mas distancia horizontal.

## Arena exclusiva del Charro Negro

rm_arena_charro conserva suelo continuo y limites laterales, sin las dos plataformas elevadas. Fondo de ciudad colonial sin columnas centrales. La embestida termina antes del borde y pasa a recuperacion/preparacion del lazo. Resto de arenas y datos de Room1 intactos.

## Presentacion y voces del Charro

Diez WAV del paquete del usuario, subtitulos y presentacion frente a frente; seis frases de combate activadas por contexto. Nueva logica en scr_charro_voice. Compilado; pendiente prueba audiovisual completa en combate.

## Charro Negro mejorado

Nueva hoja de doce poses, paso/galope segun desplazamiento y latigazo de cuerda con colision compartida con el dibujo. Control dedicado sin modificar otros jefes. Conservadas voces y escena de origen.
