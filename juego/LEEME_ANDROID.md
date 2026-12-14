# Mexiverso: adaptación Android

El proyecto editable se conserva en esta carpeta. El instalador firmado está en outputs/Mexiverso Android.apk (compilado el 8 de diciembre de 2026).

## Cambios

- Horizontal en ambas orientaciones, aspecto 16:9 conservado, sin estirar los gráficos.
- Diez contactos simultáneos como máximo: IZQ/DER, SUBIR/BAJAR, SALTO, GOLPE, PIÑATA, MARIACHI y USAR.
- MAPA, MÚSICA y PAUSA en la zona superior; botones de reintento al morir y para las escenas del Charro.
- Pausa con CONTINUAR o GUARDAR Y MENÚ; el botón Atrás de Android abre la pausa. Al pasar la aplicación a segundo plano se guarda y pausa la partida.
- Menús táctiles y diálogos colocados sobre los controles. El teclado sigue funcionando en PC. F10 activa una vista táctil de prueba.
- Los cuatro niveles ampliados, sus músicas y jefes se conservan.

## Cómo preparar el APK

Abre mexiverso.yyp de esta carpeta. Es necesario iniciar sesión en GameMaker con una cuenta que permita exportar Android y descargar el componente Android del runtime. Después configura SDK/JDK/NDK y la firma en Preferencias Android, selecciona Android/VM como destino y crea el paquete APK. Para la versión exacta de JDK/NDK utiliza los requisitos del runtime de GameMaker, no versiones elegidas al azar.

Compilación Android release completada y firma v1/v2 verificada. Herramientas locales: JBR 21, SDK 36, Build Tools 37 (Gradle también instaló 35), NDK 30.0.15729638, Gradle 8.13 y plugin 8.13.0. Se corrigieron el ABI generado a arm64-v8a y la lectura de la clave de firma en el proyecto Gradle generado. Scripts de empaquetado: work/finalize_android.py y work/assemble_android_release.ps1; se ejecutan después de regenerar el proyecto Android con Igor.

Configuración del proyecto: com.mexiverso.aventura, ARM64, Android mínimo API 23, compilación/objetivo API 36, escala con proporción, orientación horizontal. Revisa los requisitos actuales de Google Play por separado si más adelante deseas publicarlo allí.

Guía oficial: https://gamemaker.io/en/help/articles/setting-up-for-android

## Validación y límites

Compilación Windows VM y carga estructural del proyecto. Prueba del mismo código de controles en Windows: contactos simultáneos, soltar botones, ignorar toques fuera de botones, dirección derecha, movimiento+salto y congelación del juego durante pausa. Capturas de controles y pausa verificadas.

Estas pruebas NO verifican el controlador táctil, rendimiento, audio, shaders ni ciclo de vida en un teléfono físico. Eso queda pendiente de probar el APK en un teléfono físico; no había ninguno conectado durante la validación.

## Recursos principales

scripts/scr_mobile_controls: entrada, distribución y pausa. objects/obj_touch: controlador persistente. options/android/options_android.yy: opciones de Android. Los eventos de jugador, mundo, NPC y menús consumen la entrada unificada. La copia previa del código está en work/antes_android_codigo.zip, fuera del proyecto distribuido.

