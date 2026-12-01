/*
 * Copyright (c) 2026 Roberto-uc
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

// Sumador de dos numeros de 3 bits (ripple carry adder)
//   A   = ui_in[2:0]
//   B   = uio_in[2:0]
//   S   = uo_out[2:0]  (suma)
//   Cout= uo_out[3]    (acarreo de salida)
module tt_um_roberto_uc_sumador3b (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  wire [2:0] a = ui_in[2:0];
  wire [2:0] b = uio_in[2:0];
  wire [2:0] s;
  wire c1, c2, c3;

  // Sumador completo bit 0 (sin acarreo de entrada)
  assign s[0] = a[0] ^ b[0];
  assign c1   = a[0] & b[0];

  // Sumador completo bit 1
  assign s[1] = a[1] ^ b[1] ^ c1;
  assign c2   = (a[1] & b[1]) | (c1 & (a[1] ^ b[1]));

  // Sumador completo bit 2
  assign s[2] = a[2] ^ b[2] ^ c2;
  assign c3   = (a[2] & b[2]) | (c2 & (a[2] ^ b[2]));

  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out  = {4'b0000, c3, s};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;  // todos los pines uio como entradas

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, ui_in[7:3], uio_in[7:3], 1'b0};

endmodule
