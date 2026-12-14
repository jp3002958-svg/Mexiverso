# Menú principal de Mexiverso

Abre el archivo `mexiverso.yyp` de esta misma carpeta en GameMaker y pulsa F5. La primera pantalla es ahora la portada proporcionada por el usuario, con botones interactivos.

- **Comenzar juego:** inicia una partida. Si existe un guardado, pregunta antes de reemplazarlo.
- **Continuar:** recupera posición, vida, monedas, punto de recuperación y enemigos restantes. Está desactivado cuando no hay un guardado válido.
- **Configuración:** pantalla completa y mostrar/ocultar la ayuda de controles. Las preferencias se conservan entre ejecuciones.
- **Créditos:** muestra los créditos del proyecto.
- **Salir:** cierra el juego.

Selecciona con ratón o flechas arriba/abajo y confirma con Enter o Espacio. En las pantallas secundarias, Esc vuelve al menú. F11 alterna la pantalla completa.

Durante la partida, **Esc guarda el avance y regresa al menú**. También se guarda al empezar y al activar el punto de recuperación. Si el personaje está muerto o ya ganó, Esc conserva el último guardado válido. Cerrar la ventana directamente no guarda los cambios posteriores al último guardado.

Se mantienen los cinco NPC originales: Ixtli, campesino, vendedora, anciana y niño.

## Archivos principales

- `rooms/rm_menu/rm_menu.yy`: nueva room inicial.
- `objects/obj_menu/`: dibujo, navegación y acciones de los cinco botones.
- `sprites/spr_menu_portada/`: la imagen proporcionada, importada como sprite.
- `scripts/scr_session/`: guardado, recuperación, validación y preferencias.
- `objects/obj_world/`: integración de Esc, continuación y ayuda configurable.
- `objects/obj_player/Step_0.gml`: guardado al activar el punto de recuperación.
- `mexiverso.yyp`: registro de recursos y orden de las rooms.

Los datos se guardan localmente en el directorio de guardado de GameMaker con los nombres `mexiverso_partida_v1.json` y `mexiverso_config.ini`.

## Validación

Compilación Windows VM completada con runtime 2026.0.0.23. Una copia aislada de prueba superó 19 comprobaciones: inicio en menú, continuación desactivada sin datos, transición al nivel, escritura y lectura del guardado, regreso con Esc, restauración de jugador/progreso/enemigos/punto de recuperación, conservación de los NPC, configuración y persistencia, créditos, confirmación y cancelación de nueva partida, acción de salida y rechazo de un guardado corrupto. Se revisó visualmente la portada.

Los datos de prueba utilizan nombres distintos a los guardados reales. El controlador de pruebas no forma parte de esta entrega. Las preferencias privadas del IDE no fueron accesibles durante la compilación; se utilizaron los valores predeterminados del compilador.

Esta es la copia actualizada en `outputs/Mexiverso_NPC`. La copia de Downloads no fue modificada por los permisos de esta sesión.
