/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    ALU SHIFTER (4 OPERACIONES)       	//
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL      //
 *	AUTORES:    UPIIAP - RTL FORCE                  //
 *             UPIIAP - ARES LAB 			         //
 *             LAGARTO - UPIIAP DIVISION           //
 * SUPERVISO:  JORGE EDUARDO GARCIA RUIZ           //
 *					DANIEL TAPIA VALENCIA 					//
 *             ROBERTO ROMERO ESPINOSA					//
 *	TEAM LIDER: JOSE FLORES                         //
 *                                                 //
 ******************
*/
	
module	alu_shifter (
	input			[7:0]	dato_i												,
	input			[2:0]	shamnt_i												,
	input			[1:0]	ope_i													,
	output reg	[7:0]	dato_o		
);		
		
	wire			[7:0] shifted_left										;
	wire			[7:0] shifted_right										;
	assign				shifted_left	= dato_i << shamnt_i			;
	assign				shifted_right	= dato_i >> shamnt_i			;
		
	always @(*)		
	begin		
		case (ope_i)		
			2'b00:		//Esto es un shift left logical		
				dato_o = shifted_left										;
			2'b01:		//Esto es un shift right logical		
				dato_o = shifted_right										;
			2'b10:		//Esto es un rotate left
				dato_o = shifted_left | (dato_i >> (8-shamnt_i))	;
			2'b11:		//Esto un rotate rigth
				dato_o = shifted_right | (dato_i << (8-shamnt_i))	;
			default:
				dato_o = {8{1'b0}}											;
		endcase
	end
endmodule 