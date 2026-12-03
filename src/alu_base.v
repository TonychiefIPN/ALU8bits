/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    ALU ARITMETICA (9 OPERACIONES)      //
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

module alu_base#(
	parameter SIZE = 8
)(
	input				[SIZE-1: 0]		a_i						,	//Entrada A
	input				[SIZE-1: 0]		b_i						,	//Entrada B
	input				[		3:	0]		ope_i						,	//Señal para la seleccion de operacion
	output	reg	[SIZE-1: 0]		s_o						,	//Señal de salida 
	output								c_o							//Acarreo de salida
);

	//Declaracion de señales internas
	wire				[SIZE-1: 0]		sumaresta_w				;	//Para el funcionamiento de Slt y Suma/Resta
	wire									slt_w						;
	//Asignacion de la salida para retroalimentar (funcionmiento de slt)
	assign slt_w = sumaresta_w [SIZE-1]						;
	
	//ALU
	always @(*)
	begin
		case(ope_i)
		//SUMA
			4'b0000:
				s_o = sumaresta_w									;
		//RESTA									
			4'b1000:									
				s_o = sumaresta_w									;
		//AND							
			4'b0001:							
				s_o = a_i & b_i									;
		//OR									
			4'b0010:												
				s_o = a_i | b_i									;
		//XOR									
			4'b0011:									
				s_o = a_i ^ b_i									;
		//SLT			
			4'b1100:			
				s_o = {{SIZE-1{1'b0}}, slt_w}					;
		//BGE			
			4'b1101:			
				s_o = {{SIZE-1{1'b0}}, ~slt_w}				;
		//EQ
			4'b1110:
				s_o = {{SIZE-1{1'b0}},~(|(sumaresta_w))}	;
		//NEQ
			4'b1111:
				s_o = {{SIZE-1{1'b0}},(|(sumaresta_w))}	;
			default:
				s_o = {SIZE{1'b0}}								;
		endcase
	end
	
	//Instancia del sumador/restador de 8 bits
	sumres_8			sumres_8										(
		.a_i			(a_i											),
	   .b_i			(b_i											),
	   .c_i			(ope_i 								[3]	),
	   .inv_i		(ope_i 								[3]	),
	   .c_o			(c_o											),
	   .s_o			(sumaresta_w								)
	);
	
endmodule	