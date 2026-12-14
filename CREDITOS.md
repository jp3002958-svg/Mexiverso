# Mexiverso · Créditos del equipo

[Volver a la portada](README.md) · [Abrir la guía técnica](juego/README.md)

## Alexander Gamaliel Velenzuela · Arte 2D

Alexander creó los sprites de Mexiverso. Cada pose muestra un momento del movimiento. En la carrera de Xkán, por ejemplo, seis poses forman un ciclo que se repite mientras el jugador avanza.

- [Biblioteca de sprites](juego/sprites)
- [Fotogramas de carrera](juego/sprites/spr_xkan_correr_actual) y [ataque](juego/sprites/spr_xkan_ataque_actual)
- [Guía del visor de animaciones](juego/docs/VER_ANIMACIONES.md)

## Hanniel Alberto Mercado · Audio

Hanniel se encargó de buscar y seleccionar los audios del juego. La música ambienta los niveles, las voces dan identidad a los personajes y los efectos ayudan a reconocer los ataques.

- [Biblioteca de sonidos](juego/sounds)
- [Efectos de combate por enemigo](juego/docs/SONIDOS_ENEMIGOS.md)
- [Voz del Charro Negro](juego/docs/VOZ_CHARRO.md)

La selección de audio se acredita a Hanniel. Las composiciones, interpretaciones y grabaciones de terceros conservan sus créditos y licencias originales.

## Jesús Humberto Robles Loredo · Programación, desarrollo general y pruebas

Jesús programó los scripts en GameMaker Language (GML), se encargó del desarrollo general y realizó pruebas de jugabilidad. El código conecta las acciones del jugador con las animaciones, los sonidos y las reglas de cada nivel.

- [Scripts de juego](juego/scripts) y [eventos de los objetos](juego/objects)
- [Arquitectura del proyecto](juego/docs/ARQUITECTURA.md)
- [Herramientas de validación](juego/tools) y [registro de pruebas](juego/docs/PRUEBAS.md)

## Cómo se integra el trabajo del equipo

Durante un ataque, el código recibe la orden del jugador y activa el golpe. Los sprites muestran el movimiento de Xkán y los efectos sonoros ayudan a distinguir el impacto. En las pruebas se revisa que la respuesta visual, el sonido y el daño coincidan.

## Guía para futuras pruebas

| Área | Qué probar | Resultado esperado |
|---|---|---|
| Animación | Correr, saltar y atacar en ambas direcciones | Las poses cambian sin desplazar los pies al cambiar de animación. |
| Audio | Entrar en una arena y combatir | Se distinguen la música, la voz del jefe y los impactos. |
| Movimiento | Subir una escalera y saltar hacia una plataforma | El personaje se suelta y aterriza sobre el suelo. |
| Controles táctiles | Mantener una dirección y tocar salto y ataque | El juego reconoce las pulsaciones simultáneas. |

Para reportar un fallo, anota la versión del juego, el dispositivo, el nivel, los pasos para reproducirlo y lo que ocurrió. Consulta el [estado de la versión](README.md#estado-de-la-versión-010) para conocer las comprobaciones pendientes.
