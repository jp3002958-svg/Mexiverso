# Charro Negro: caballo y latigazo

Sprite original nuevo: 12 poses, seis de marcha/galope, dos de reposo y cuatro de ataque. La marcha avanza segun distancia recorrida. Control exclusivo en scr_charro_boss; otros jefes conservan su IA. Sprite con alpha y shader que descarta el halo de muy baja opacidad, conservando el PNG original.

Preparacion de 50 pasos; latigo activo entre pasos 9 y 23 de la ejecucion, alcance aproximado de 358 px desde la mano. Cuerda de 20 segmentos; dibujo y dano comparten puntos. Una aplicacion de dano por ataque, bloqueada por solidos y por invulnerabilidad. Puede esquivarse saltando o quedando detras. Recuperacion antes de alternar con embestida. El caballo se acerca a paso lento y acelera durante embestida; limita su avance antes del borde.

Se preservan dialogos y relato posterior a la derrota. Fuente: arte_fuente/Charro_caballo_y_latigo.png, generada con imagegen. Prompt en PROMPT_CHARRO_MEJORADO.txt. Compilacion y referencias verificadas; pendiente comprobar balance y alineacion durante una pelea completa.
