# RPHunter Cozy

## El bosque de las luciérnagas

Un prototipo original de aventura y plataformas 2D: una aldea entre flores, un bosque en tonos salvia y unas ruinas que esperan recuperar su luz. La estética es cálida, tranquila y de píxel nítido; conserva las plataformas y la exploración de la planificación de RPHunter.

**Proyecto independiente en GameMaker LTS 2026.** El repositorio original `YersonGames/RPHunter` permanece separado. Este proyecto es un avance jugable para la EVA3, no el metroidvania completo descrito en la planificación.

## Abrir y jugar

1. Abre `RPHunter_Cozy.yyp` en GameMaker LTS 2026.
2. Pulsa **F5** o el botón **Run / ▶**.
3. Pulsa **Enter** para comenzar o continuar.
4. Habla con Elia cerca de las primeras casas.
5. Descansa con **E** en un altar verde: guarda y recupera corazones. El doble salto ya está disponible desde el inicio.
6. Encuentra al menos **8 de las 12 luciérnagas** y llévalas al santuario de las ruinas, al este. Puedes seguir explorando tras restaurarlo.

| Tecla | Acción |
| --- | --- |
| A / D o flechas izquierda / derecha | Caminar |
| Espacio, W o flecha arriba | Saltar; mantener para un salto más alto |
| Espacio otra vez en el aire | Doble salto, disponible desde el inicio |
| E | Hablar, descansar o activar el santuario |
| H | Árbol de habilidades; clic en una tarjeta para aprenderla |
| M / Tab | Abrir o cerrar el mapa |
| Esc | Pausa / regresar |
| R | Volver al último punto de descanso |
| V | Pausar o reanudar la música |

El progreso se guarda localmente al recoger luciérnagas y al descansar. No requiere Internet durante el juego y no recopila datos. El archivo `rphunter_cozy_save.ini` vive en el directorio de guardado que administra GameMaker, fuera de los archivos fuente.

## Lo que incluye esta versión

- Personaje con máscara de colisión fija, movimiento suave, salto variable, margen para saltar al borde de una plataforma y doble salto desde el inicio.
- Un escenario de 3200 × 360 píxeles, con cámara de 640 × 360 y ventana inicial de 1280 × 720.
- Tres ambientes conectados: Aldea Floral, Bosque de Seda y Ruinas del Alba.
- Casas, árboles rosados y salvia, flores, faroles, altares y ruinas con recursos visuales propios.
- Doce luciérnagas coleccionables, conversación con Elia, puntos de descanso y un objetivo final alcanzable.
- Inicio, HUD, pausa, mapa, ayuda y finalización con botones clicables, iconos florales y texto medido dentro de sus recuadros.
- Árbol de cinco talentos con velocidad, saltos mejorados, corazón extra y recogida ampliada; progreso guardado localmente. Consulta `docs/HABILIDADES.md`.
- Música ambiental y efectos de salto, recogida y descanso, sintetizados para este proyecto.

## Organización

| Carpeta | Contenido |
| --- | --- |
| `objects/` | Personaje, controlador, terreno e interactivos |
| `sprites/` | Sprites editables, capas y fotogramas PNG |
| `rooms/` | Sala principal y colocación de instancias |
| `scripts/` | Guardado, interacciones y utilidades de interfaz |
| `sounds/` | Audio WAV original y configuración de los sonidos |
| `options/` | Configuración del proyecto y Windows |
| `docs/` | Controles, alcance y correspondencia con la evaluación |
| `tools/` | Verificación de integridad de los recursos |

## Alcance y próximos avances

La EVA3 pide un avance: personaje, fondo, movimiento, assets y orden del proyecto. El combate, los ataques descendentes, el dash, el inventario completo, el jefe, los tres personajes secundarios y la historia completa del documento de planificación son trabajo futuro. No están implementados ni se presentan como terminados.

El aspecto cozy toma como referencia general la calidez de los juegos de exploración como Forager. No utiliza sprites, música, logotipos ni personajes de Forager.

## Recursos y autoría

Código, arte en píxeles y audio creados para esta versión con asistencia de ChatGPT, por encargo de Amanda Álvarez. Las fuentes de interfaz son Arial y Georgia del sistema Windows; no se distribuyen archivos de esas fuentes. Los recursos del juego están dentro del proyecto y pueden editarse en GameMaker.

## Verificación

Ejecuta `python tools/validate_project.py` para comprobar referencias, eventos, fotogramas PNG, dimensiones, archivos de sonido y orden de creación de la sala. La compilación y la prueba en el motor se documentan en `docs/VALIDACION.md`.

Para compartir cambios con otras personas, usa este repositorio privado y concede acceso solo a quienes quieras invitar. Guardar en GameMaker modifica los archivos locales; los cambios se publican en GitHub al crear un commit y hacer push.
