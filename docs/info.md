<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Este proyecto es un decodificador de hexadecimal a 7 segmentos de 4 bits. El circuito recibe cuatro entradas binarias: A, B, C y D. Estas entradas representan valores hexadecimales del 0 al F (del 0 al 15). Mediante el uso de puertas lógicas combinacionales (AND, OR y NOT), el circuito determina qué segmentos deben activarse. Las siete salidas son: a, b, c, d, e, f y g. Cada salida controla un segmento de un visualizador de 7 segmentos. El circuito no utiliza memoria ni señal de reloj. Funciona mediante lógica booleana combinacional. El diseño está descrito en Verilog HDL y está destinado a ser sintetizado utilizando el flujo de Tiny Tapeout.

## How to test

Para probar el circuito, se aplican las 16 combinaciones posibles de entrada binaria en los pines ui_in[3:0] (correspondientes a A, B, C y D, desde 0000 hasta 1111) y se verifica que las salidas uo_out[6:0] (segmentos a, b, c, d, e, f y g) activen el patrón correcto para cada carácter hexadecimal del 0 al F. En entorno de simulación (RTL y Gate-Level con cocotb), el testbench recorre secuencialmente los valores del 0 al 15 y compara cada salida con la tabla de verdad esperada. En hardware físico, basta con alternar los interruptores de entrada (DIP switches) en cada combinación binaria y comprobar visualmente el carácter mostrado en el visualizador de 7 segmentos.

## External hardware

- Visualizador de 7 segmentos (cátodo común o ánodo común, según la configuración de salida).
- 7 resistencias limitadoras de corriente (por ejemplo, de 220 Ω a 330 Ω) conectadas en serie con cada segmento (a–g).
- 4 interruptores DIP (o pulsadores con resistencias pull-down/pull-up) para introducir los valores binarios A, B, C y D (opcional si se utilizan los interruptores integrados de la placa de pruebas de Tiny Tapeout).
