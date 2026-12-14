# Mexiverso — personajes y escenarios ilustrados

Se adaptó la lámina proporcionada a recursos de juego separados, con transparencia real y animaciones. La lámina es una composición de referencia, no un paquete original de PNG individuales; por ello se recrearon sus personajes, texturas e iconos siguiendo sus diseños y se integraron al proyecto existente.

## Incorporado al juego

- Xkán: 24 fotogramas distribuidos entre reposo, carrera, ataque, salto, daño y muerte. La orientación se invierte al caminar hacia la izquierda.
- Guardianes, alebrijes y calaveras: tres apariencias animadas para los cinco enemigos. Efectos visuales al golpear y derrotar enemigos.
- Ixtli, campesino, vendedora, anciana y niño: cinco personajes con animación e interacción mediante **E**. Solo responde el personaje más cercano.
- Murciélagos animados como ambientación de las ruinas.
- Hierba, tierra con raíces, mampostería con musgo y grecas: texturas repetidas sobre las superficies sólidas existentes.
- Casas, mercado, columnas, portal, árboles, cactus, macetas, flores, cajas, brasero y papel picado.
- Panorama continuo de pueblo, ruinas y desierto con desplazamiento a distinta velocidad de la cámara.
- HUD con retrato, corazones, monedas y nombres de las zonas; pantallas de muerte y victoria renovadas.
- Quince monedas recogibles en las plataformas, con contador y destellos.

## Controles

| Acción | Tecla |
| --- | --- |
| Mover | A/D o flechas |
| Saltar | Espacio, W o flecha arriba |
| Atacar | J o X |
| Hablar | E |
| Reiniciar | R |

El objetivo sigue siendo derrotar a los cinco guardianes y llegar al arco. Las monedas son opcionales. El brasero señala el punto de recuperación.

## Archivos y organización

Proyecto de destino: `mexiverso.yyp`.

Se agregaron **48 recursos de sprites**: seis animaciones de Xkán, nueve conjuntos de personajes, dieciséis texturas/decoraciones, dieciséis iconos/efectos y un panorama. Sumados a las tres máscaras originales, el proyecto contiene 51 sprites.

Carpetas de recursos: `Sprites/Personajes`, `Sprites/Terreno`, `Sprites/Decoracion`, `Sprites/Interfaz` y `Sprites/Fondos`. Los archivos PNG y YY viven en `sprites/`.

Se crearon `objects/obj_npc/`, `objects/obj_pickup/` y `objects/obj_fx/`. Se actualizaron los eventos de jugador, enemigo, suelo y controlador del mundo. Se actualizó `mexiverso.yyp` para registrar los nuevos recursos. Las máscaras originales de colisión se conservaron para mantener el comportamiento verificado.

En `options/windows/options_windows.yy` se amplió la página de texturas a 4096 × 4096 para evitar que GameMaker redujera el panorama durante la compilación.

Los cinco atlas originales generados se guardaron en `arte_fuente/`: `xkan_atlas.png`, `reparto_atlas.png`, `entorno_atlas.png`, `panorama.png` e `iconos_atlas.png`. Algunos iconos adicionales —llave, cofre, pergamino y pluma— quedan disponibles como recursos para futuras ampliaciones; no añaden nuevas mecánicas por sí solos.

## Validación

Compilación Windows VM con GameMaker runtime 2026.0.0.23. Se ejecutaron y superaron 25 comprobaciones dentro del motor, incluyendo las mecánicas anteriores, diálogo con NPC, recolección de monedas, número de fotogramas, aparición de los aldeanos y carga de recursos. Se revisó visualmente el escenario inicial y el HUD. No se añadieron música ni sonidos.

## Generación del arte

Se utilizó la herramienta integrada de generación de imágenes, con la lámina del usuario como referencia. Especificaciones de los cinco prompts utilizados:

1. **Xkán:** atlas transparente de seis columnas y cuatro filas, personaje de cabello negro, piel morena, pañuelo rojo, pantalón crema y botas; seis poses de reposo, seis de carrera, seis de ataque y seis de salto/daño/muerte. Pixel art detallado, vista lateral derecha, escala y base consistentes, sin rótulos ni fondos.
2. **Reparto:** atlas transparente de seis por seis; seis poses por fila de guardián con plumas y escudo, alebrije, calavera e Ixtli; dos poses de campesino, vendedora y anciana; tres de murciélago y niño. Mantener vestuario, paleta y estilo de la referencia.
3. **Entorno:** atlas de cuatro por cuatro; hierba, tierra, mampostería, greca, columna, portal, caja, maceta, árbol, cactus, flores, papel picado, casa, mercado, brasero y puente. Texturas completas en la primera fila y objetos aislados transparentes en las demás; vista lateral, sombreado y materiales detallados.
4. **Panorama:** paisaje continuo horizontal de pueblo mexicano, pirámide/ruinas con cascada y desierto con cactus; cielo de amanecer y montañas de fondo; sin personajes, texto ni interfaz; contraste subordinado al plano jugable.
5. **Iconos:** atlas transparente de cuatro por cuatro; corazón lleno/vacío, moneda, flor, llave, calavera decorada, cofres cerrado/abierto, pergamino, corte azul, impacto, magia, sol, pluma, marcador y retrato de Xkán. Estilo pixel art con detalles dorados y turquesa.

Los atlas se dividieron en fotogramas y se importaron como sprites nativos de GameMaker conservando su canal alfa.

