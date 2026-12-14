# Intro: movimiento y transiciones suaves

Se conservan las imágenes, narración y puntos de sincronización. Dibujado a 60 FPS con interpolación temporal limitada a 80 ms respecto al audio, curvas suaves de acercamiento y desplazamiento lateral, y fundidos de 0.7 s entre escenas. No se han creado ilustraciones intermedias nuevas ni animación corporal: los fotogramas de movimiento se calculan en tiempo real.

A pausa tanto narración como movimiento; izquierda/derecha cambian escena y reajustan el reloj; Esc omite. Corrección de coordenadas UV para tomar la ubicación real de la imagen en la página de texturas. Subtítulos siguen los puntos originales de la narración.

Compilación comprobada. Pendiente revisión audiovisual de la introducción completa.
