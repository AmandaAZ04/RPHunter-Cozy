# Validación de esta versión

Fecha: 1 de diciembre de 2026. Motor: GameMaker LTS 2026, IDE 2026.1.1.34 y runtime 2026.1.1.30. Plataforma de prueba: Windows VM.

## Comprobaciones completadas

- Compilación nativa sin errores.
- Carga y ejecución del proyecto en GameMaker.
- 426 comprobaciones de integridad del proyecto: referencias, objetos, eventos, fotogramas, capas PNG, dimensiones, sonidos y orden de creación de instancias.
- 15 comprobaciones dentro de la máquina virtual real de GameMaker, sobre una copia aislada con entradas deterministas y archivo de guardado de prueba independiente.

| Prueba dentro del motor | Resultado |
| --- | --- |
| Fuentes de interfaz disponibles | Pasa |
| Caminar hacia la derecha y permanecer en el suelo | Pasa |
| Ascender al saltar | Pasa |
| Aterrizar sin superposición con el terreno | Pasa |
| Aterrizar en una plataforma elevada | Pasa |
| Colisión con el costado de una plataforma | Pasa |
| Descanso, desbloqueo de habilidad y guardado | Pasa |
| Ganar altura adicional con el doble salto | Pasa |
| Regresar al punto de descanso tras caer | Pasa |
| Recoger una luciérnaga y registrar su identidad | Pasa |
| Impedir restaurar el santuario con menos de 8 luces | Pasa |
| Restaurar el santuario y abrir la finalización | Pasa |
| Volver a leer habilidad, finalización y colección guardadas | Pasa |
| Abrir el mapa y pausar el juego | Pasa |
| Cerrar el mapa y reanudar el juego | Pasa |

El doble salto alcanzó una altura de pies de 158,64 píxeles desde un suelo a 304 píxeles; el primer salto de la misma prueba alcanzó 230,82. Se revisaron visualmente el escenario, el HUD, la pantalla inicial, el mapa y la pantalla de finalización. Las pruebas automáticas comprueban el comportamiento del prototipo y no sustituyen la evaluación de la docente ni una revisión exhaustiva de todos los recorridos posibles.

## Alcance de las pruebas

El controlador original del personaje, el terreno, las interacciones y el sistema de guardado se ejecutaron en el motor. Las entradas de teclado se sustituyeron por una secuencia determinista solo en la copia de prueba. Esa automatización y su progreso no están activos en el proyecto entregado.

El audio se compiló y se inicializó dentro del motor; no se certificó su calidad de escucha en todos los dispositivos. No se probaron exportaciones a Android, HTML5, macOS ni consolas.
