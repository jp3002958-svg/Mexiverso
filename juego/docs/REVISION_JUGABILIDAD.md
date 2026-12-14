# Correcciones prioritarias

- Se conservan monedas y mariachi al pasar de una arena al siguiente nivel; una nueva partida limpia ese inventario.
- El salto desde una escalera deja de ignorar todas las paredes: solo permite atravesar el borde de la plataforma de esa escalera mientras asciende.
- El punto de guardado centra correctamente la caja del jugador.
- Continuar comprueba que el guardado corresponde al nivel y arena. Si editaste el mapa y la posición guardada queda dentro de una pared, vuelve al inicio seguro.

Compilación y validación estructural completadas. Estas comprobaciones no sustituyen recorrer y jugar todas las rutas.
