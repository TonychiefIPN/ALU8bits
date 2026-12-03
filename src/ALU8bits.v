/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    ALU IMPLEMENTACION (13 OPERACIONES) //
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

module ALU8bits#(
	parameter SIZE = 8
)(
	input 					clk_i			,
	input 					load_i		,
	input 	[SIZE-1:0]	data_i		,
	input		[		4:0]	ope_i			,					
	output	[SIZE-1:0]	s_o			,					
	output					c_o								
);	

	//Declaracion de señales internas 
	wire		[SIZE-1:0]	a_w			;
	wire		[SIZE-1:0]	b_w			;

	//Instancia de los registros 
	registros 			registrosv		(
		.clk_i			(clk_i			),
	   .load_i			(load_i			),
	   .data_i			(data_i			),
	   .a_o				(a_w				),
	   .b_o				(b_w				)
	);
	
	//Instanacia de los registros 
	alu_completa		alu_completav	(
		.a_i				(a_w				),
		.b_i				(b_w				),
		.ope_i			(ope_i			),	
		.s_o				(s_o				),
		.c_o				(c_o				)
	);
	
endmodule 	