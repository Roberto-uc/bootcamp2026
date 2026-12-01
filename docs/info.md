<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Sumador de dos numeros de 3 bits implementado como un ripple carry adder con tres sumadores completos.
El numero A entra por ui[2:0], el numero B por uio[2:0], y el resultado A+B (0 a 14) sale por uo[3:0],
donde uo[3] es el acarreo de salida.

## How to test

Coloca un valor de 0 a 7 en ui[2:0] (A) y otro en uio[2:0] (B). Lee el resultado en uo[3:0].
Ejemplo: A = 5 (101), B = 6 (110) -> uo[3:0] = 1011 (11).

## External hardware

Ninguno. Se pueden usar los interruptores DIP y LEDs de la tarjeta de Tiny Tapeout.
