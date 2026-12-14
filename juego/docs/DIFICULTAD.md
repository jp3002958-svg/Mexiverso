# Dificultad

Jugar ofrece Facil, Medio e Imposible antes de comenzar o continuar. Opciones permite cambiar la preferencia. Se guarda en mexiverso_dificultad.ini; tambien se aplica a partidas existentes. No cambia velocidad ni vida del jugador.

Facil: velocidad rival 75%, esperas de ataque 150%, vision 400 px, memoria 120 pasos, busqueda de aterrizaje hasta 160 px y punteria menos precisa.
Medio: velocidad 100%, esperas 100%, vision 640 px, memoria 240 pasos y saltos hasta 240 px.
Imposible: velocidad 140%, esperas 65%, vision 800 px, memoria 420 pasos y busqueda de saltos hasta 320 px cuando la fisica permite aterrizar. Los tiradores anticipan movimiento horizontal; el Charro escoge latigo de cerca y embestida de lejos; otros jefes anticipan la posicion objetivo.

Se mantienen enteros los contadores y la duracion activa de los ataques para conservar eventos, impactos y animaciones. Los saltos siguen comprobando espacio y aterrizaje. No es navegacion global: solo pueden alcanzar plataformas dentro de su salto.
