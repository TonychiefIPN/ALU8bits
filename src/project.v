/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    ALU IMPLEMENTACION (13 OPERACIONES) //
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL      //
 *	AUTORES:    UPIIAP - RTL FORCE                  //
 *             UPIIAP - ARES LAB 			        //
 *             LAGARTO - UPIIAP DIVISION            //
 * SUPERVISO:  JORGE EDUARDO GARCIA RUIZ            //
 *					DANIEL TAPIA VALENCIA 			//
 *             ROBERTO ROMERO ESPINOSA				//
 *	TEAM LIDER: JOSE FLORES                         //
 *                                                  //
 ******************
*/

`default_nettype none

module tt_um_ALU8bits (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // All output pins must be assigned. If not used, assign to 0.
  //assign uo_out  = ui_in + uio_in;  // Example: ou_out is the sum of ui_in and uio_in


  ALU8bits alu_u0(
		.clk_i			(clk),
		.load_i			(uio_in[5]),
		.data_i			(ui_in),
		.ope_i			(uio_in[4:0]),					
		.s_o				(uo_out),					
		.c_o				(uio_out[6])					
	);	
  
  assign uio_out[7]   = 1'b0;
  assign	uio_out[5:0] = 6'b0;
  assign uio_oe = 8'b01000000;
  
  
  // List all unused inputs to prevent warnings
  wire _unused = &{ena, rst_n, 1'b0, uio_in[6], uio_in[7]};

endmodule
