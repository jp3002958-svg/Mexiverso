# Editar San Lucero

CÃ“MO EDITAR EL NIVEL 1

1. Extrae el ZIP y abre mexiverso.yyp de esta carpeta.
2. En GameMaker, abre Rooms > 01_San_Lucero > Room1.
3. Selecciona la capa que quieres modificar. MantÃ©n la cuadrÃ­cula en 32 x 32.
4. Selecciona una pieza existente para moverla, copiarla o eliminarla. TambiÃ©n puedes arrastrar los objetos obj_ed_* desde el explorador de recursos.
5. Guarda y ejecuta una partida NUEVA para probar tus cambios; Continuar restaura personajes y monedas de la partida guardada.

CAPAS
Terreno: bloques sÃ³lidos con colisiÃ³n.
Escaleras: escaleras independientes.
Decoracion: casas, Ã¡rboles, puestos, columnas y antorchas.
Guardado_y_salida: braseros de guardado y puerta del jefe.
Objetos: monedas y guitarrÃ³n.
Instances: XkÃ¡n, enemigos y NPC; tambiÃ©n permite efectos creados durante el juego.
Control: controlador del juego. Conserva su instancia obj_world.

PIEZAS PARA ARRASTRAR
obj_ed_bloque_piedra, obj_ed_bloque_madera, obj_ed_bloque_templo, obj_ed_bloque_tierra, obj_ed_bloque_cueva.
Los bloques colocados miden 32 x 32 (escala X/Y 0.5 sobre sprites de 64). Duplica uno existente para conservar el tamaÃ±o. Si arrastras uno nuevo, pon ambas escalas en 0.5. TambiÃ©n admite bloques mÃ¡s grandes: su dibujo y colisiÃ³n se adaptan.
obj_ed_escalera: en el editor se representa como una franja rectangular; en el juego muestra largueros y peldaÃ±os con textura. Ancho recomendado 32; altura = 32 multiplicado por la escala Y. Por ejemplo, escala Y 6 crea una escalera de 192 pÃ­xeles. Su extremo superior e inferior deben alcanzar los suelos que conecta.
obj_ed_casa, obj_ed_mercado, obj_ed_arbol, obj_ed_columna y obj_ed_antorcha: decoraciÃ³n sin colisiÃ³n. Puedes moverla y cambiar su tamaÃ±o.
obj_ed_guardado y obj_ed_puerta_jefe: sus ubicaciones se leen del editor al iniciar el nivel.
obj_pickup: moneda. obj_enemy: enemigo. obj_ed_guitarron: desbloquea el mariachi.
obj_ed_npc_ixtli, obj_ed_npc_vendedora, obj_ed_npc_anciana y obj_ed_npc_guardian: NPC con diÃ¡logo ya configurado.

El suelo y las escaleras ya NO se regeneran a partir de una lista de posiciones. El mapa de M se obtiene de los bloques colocados. El nÃºmero de guardianes necesarios para abrir la puerta se calcula a partir de los enemigos de Room1.
El paisaje lejano, las paredes de fondo y el agua decorativa siguen dibujÃ¡ndose por cÃ³digo; las piezas jugables, personajes y decoraciÃ³n principal son editables en la room.
Conserva un solo obj_player y un solo obj_world. Evita rotar los bloques y las escaleras: el movimiento sigue siendo de plataformas laterales. Comprueba tus saltos al cambiar alturas o huecos.

VALIDACIÃ“N
Room1 contiene 1.424 instancias, entre ellas 1.235 bloques y 23 escaleras. CompilaciÃ³n correcta y prueba de arranque en el motor confirmando los mismos recuentos. Falta una partida completa tras la conversiÃ³n.

## Añadir enemigos

Arrastra `Objects > Combate > obj_enemy` a Instances, sobre un suelo y sin introducirlo dentro de los bloques. Prueba con partida nueva: Continuar restaura el conjunto de enemigos guardado. La puerta exige derrotar el número de enemigos leído al iniciar Room1.

## Cambiar la secuencia de jefes

Edita `Scripts > Campana > scr_campaign`. Mantén sincronizados mx_stage_room, mx_stage_arena y mx_stage_boss. Para añadir una quinta etapa también hay que ampliar validación de guardado, condición final y presentación del mapa; no basta con añadir una room.

## Profundidad visual

El acabado es 2.5D: plataformas laterales con texturas, relieve y sombras dibujadas. No es geometría 3D. Las paredes subterráneas y el paisaje distante siguen en Draw Begin de obj_world.
