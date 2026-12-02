<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Two inputs, A (ui[0]) and B (ui[1]), feed eight gates built with Verilog operators. The design is purely combinational: no clock is used, outputs change as soon as the inputs change.

## How to test

Flip the two input switches and watch the eight LEDs. Compare with the truth tables. The simulation testbench checks all four input combinations.

## External hardware

Two switches (or DIP switches) on ui[0], ui[1] and 8 LEDs on the outputs.
