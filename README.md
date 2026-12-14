# Control PID 2-DOF de una plataforma maglev (1 GDL)

Proyecto del ramo "Modelación de Procesos" (Ing. Civil Electrónica, UdeC). Modelé una plataforma de levitación magnética de un grado de libertad y le diseñé un controlador PID 2-DOF para controlar su altura. Todo está simulado en MATLAB/Simulink.

## De qué trata

La planta es no lineal y de tercer orden: la mecánica de la plataforma (una EDO de 2.º orden) está acoplada con la corriente de la bobina (una EDO de 1.er orden). Además es inestable en lazo abierto, así que sin control la plataforma colapsa.

Usé un PID de dos grados de libertad porque deja ajustar por separado cómo responde el control a la referencia y a la altura medida, con los pesos `b` (proporcional) y `c` (derivativo). Así se puede suavizar la respuesta a cambios de referencia sin perder rechazo a perturbaciones.

## Archivos

- `parametros_maglev.m`: constantes físicas del sistema y parámetros del controlador.
- `simulacion_maglev.slx`: modelo no lineal y lazo de control en Simulink.

## Cómo correrlo

1. Ejecutar `parametros_maglev.m` en MATLAB para cargar las variables al workspace.
2. Abrir `simulacion_maglev.slx` y correr la simulación.

Hecho en MATLAB R2025a.

## Resultados

### Diagrama de bloques en Simulink
![Diagrama de bloques Simulink](diagrama-simulink.png)

### Respuesta temporal
![Respuesta del sistema Maglev](respuesta-maglev.png)

Con `b = 1` y `c = 0`, ante un escalón del 5% en la altura de referencia, el sistema tiene un sobrepaso de 4.82% y un tiempo de establecimiento de 1.69 s. 

Elegí `c = 0` para evitar picos en la señal de control (*derivative kick*): con `c` distinto de cero, la derivada de la referencia en el escalón es un impulso. Elegí `b = 1` porque fue el valor que más redujo el tiempo de establecimiento sin un sobrepaso grande.

## Lo que aprendí

Desde las primeras pruebas, con el controlador P, noté que la inestabilidad del sistema sería el mayor desafío. Después de muchas pruebas con controladores P, PI y PID, desarrollé una estrategia y un criterio más eficientes para abordar los problemas. Además, mejoré mi capacidad para decidir cuándo usar cuál.
