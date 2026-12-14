# Arquitectura

## Flujo de campaña

`rm_intro` → `rm_menu` → `Room1` → `rm_arena_charro` → `rm_barranca` → `rm_arena_llorona` → `rm_templo` → `rm_arena_nahual` → `rm_alebrijes` → `rm_arena_alebrije`.

El menú también permite continuar. `scr_campaign` concentra el orden; el índice de etapa empieza en 0. El tipo gráfico del jefe es independiente: Llorona=0, Charro=1, Nahual=2, Alebrije=3. No intercambies estos números en los ataques del enemigo.

## Responsabilidades

| Sistema | Responsable | Alcance |
|---|---|---|
| Historia | obj_intro | Imágenes, tiempos, narración y salida al menú |
| Menú | obj_menu | Inicio, carga, opciones y créditos |
| Partida | obj_world | Inicialización, HUD, mapa y eventos generales |
| Campaña | scr_campaign | Relación entre etapa, room, arena y jefe |
| Jugador | obj_player | Entradas, escalada, animaciones y ataques |
| Enemigos/jefes | obj_enemy | IA, patrones, daño y dibujo |
| Proyectiles enemigos | obj_enemy_shot | Trayectorias y colisiones |
| Poderes | obj_poder | Piñata, mariachi y ataques de jefes |
| Colisión | obj_solid + scr_motion | Movimiento y sólidos |
| Editor del nivel | obj_ed_* + scr_lucero_grid | Piezas, escaleras, guardado y salida |
| Relieve | scr_terrain_render | Apariencia de materiales, sin alterar colisión |
| Audio de partida | scr_audio | Canales de música y ciclo de vida |
| Guardado | scr_session | Datos de la partida y ajustes |
| Cámara | scr_camera | Seguimiento y límites |

## Ciclo de vida

`obj_world` inicia la música y la cámara en Create. Su Step llama a los módulos de audio y cámara. Clean Up libera ambos. Room Start lee las instancias editadas del nivel 1 mediante `mx_read_editor_room`, una vez creadas las piezas.

Room1 se construye en el editor. Otras regiones y las arenas todavía generan plataformas desde Create de obj_world; no son mapas totalmente convertidos al editor. Esto está conservado intencionalmente para no cambiar su jugabilidad durante la reorganización.

Los eventos Step mantienen la simulación; Draw y Draw GUI muestran sprites y HUD. Los sprites animados del jugador no sustituyen su máscara de colisión. El terreno y las escaleras conservan sus objetos independientes.

## Carpetas

Las carpetas del navegador de GameMaker son categorías virtuales definidas en el proyecto. En disco, GameMaker mantiene `objects/`, `rooms/`, `scripts/`, `sprites/`, `sounds/` y `shaders/`. No muevas manualmente archivos `.yy` o PNG entre ellas.

Se conservan nombres existentes como Room1 y snd_aventura_san_lucero para evitar romper referencias. Este último contiene actualmente el tema del Charro Negro.
