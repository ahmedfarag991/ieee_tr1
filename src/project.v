/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none
// Tiny Tapeout project: Logic Gates Playground
module tt_um_edu_logic_gates (
    input  wire [7:0] ui_in,    // dedicated inputs
    output wire [7:0] uo_out,   // dedicated outputs
    input  wire [7:0] uio_in,   // bidirectional pins: input path
    output wire [7:0] uio_out,  // bidirectional pins: output path
    output wire [7:0] uio_oe,   // bidirectional pins: output enable (1 = output)
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,      // clock
    input  wire       rst_n     // reset, active LOW
);

  wire a = ui_in[0];
  wire b = ui_in[1];

  assign uo_out[0] = a & b;        // AND
  assign uo_out[1] = a | b;        // OR
  assign uo_out[2] = a ^ b;        // XOR
  assign uo_out[3] = ~(a & b);     // NAND
  assign uo_out[4] = ~(a | b);     // NOR
  assign uo_out[5] = ~(a ^ b);     // XNOR
  assign uo_out[6] = ~a;           // NOT A
  assign uo_out[7] = a & ~b;       // A AND (NOT B)

  assign uio_out = 8'h00;
  assign uio_oe  = 8'h00;

  // Silence "unused signal" warnings
  wire _unused = &{ena, clk, rst_n, ui_in[7:2], uio_in, 1'b0};

endmodule

