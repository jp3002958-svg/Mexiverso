# Verificación y mantenimiento

## Verificado en esta entrega

- Compilación Windows VM con runtime 2026.0.0.23: correcta.
- Datos de Room1 comparados antes/después: idénticos excepto carpeta virtual del navegador.
- Inventario y comprobación de recursos: ejecutar `python tools/validar_proyecto.py` desde la carpeta del proyecto. No requiere paquetes adicionales.

La validación estructural no sustituye una prueba de juego. No se ha realizado una partida completa después de reorganizar.

## Pruebas manuales pendientes

1. Ejecutar desde GameMaker: historia, menú y Jugar.
2. Nueva partida: suelo, saltos, escaleras en ambos sentidos y salto desde el extremo superior.
3. Atacar cada tipo de enemigo, recibir daño y morir/reiniciar.
4. Lanzar piñata, obtener guitarrón e invocar mariachi. Verificar cambio y restauración de música; probar V.
5. Abrir/cerrar M y B, alternar F11, guardar con Esc y continuar.
6. Terminar Room1, pulsar E en la puerta, comprobar Charro Negro y continuar a rm_barranca tras vencerlo.
7. Completar las demás arenas y verificar victoria final.

## Compilar

Abre mexiverso.yyp con GameMaker y ejecuta con F5 en Windows VM. Usa Limpiar antes de recompilar si el IDE muestra imágenes antiguas. Reabre el proyecto si estaba abierto durante una edición externa, evitando sobrescribir los archivos nuevos con contenido antiguo del IDE.

## Copias de seguridad

Antes de modificar mapas, duplica la carpeta completa o crea un ZIP. Usa control de versiones para .yyp, .yy y .gml, junto con los recursos de arte/audio. No distribuyas cachés del compilador como parte del proyecto fuente.
