# Efectos por enemigo

18 WAV originales del paquete del usuario, tres variantes por familia. Verificados por SHA-256 contra Archivos.json y lectura de encabezados WAV.

- Guardia: golpe al atacar por contacto o lanzar; choque metálico al recibir daño y caer.
- Alebrije: zarpazo al dañar por contacto; ataque mágico exactamente al emitir proyectiles (una vez por ráfaga).
- Esqueleto: ataque al contacto o lanzamiento; derrumbe al morir.

No se asignan voces de dolor inexistentes. Jefes excluidos: conservan sus diálogos. Un efecto por evento, variantes alternadas, distancia máxima 720 píxeles, volumen reducido con la distancia y máximo seis efectos simultáneos. Los canales se limpian al cambiar de room. V conserva su función de silenciar música, no los efectos.

Recursos en Audio/Combate. Lógica central en scr_enemy_sfx; llamadas desde scr_combat y obj_enemy. Archivos de muestra completa no importados para evitar reproducir efectos ajenos a la acción.

Compilado y validado estructuralmente; pendiente comprobación auditiva durante una partida.
