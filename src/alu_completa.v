/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    ALU COMPLETA (13 OPERACIONES)       //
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

module alu_completa#(
	parameter SIZE = 8
)(
	input		[SIZE-1:0]	a_i								,	//Entrada A
	input		[SIZE-1:0]	b_i								,	//Entrada B
	input		[		4:0]	ope_i								,	//Señal para la seleccion de operacion
	output	[SIZE-1:0]	s_o								,	//Salida de la ALU
	output					c_o									//Acarreo de salida
);				
				
	//Declaracion de señales internas 				
	wire 		[SIZE-1:0]	alubas_w							;	//Resultado de suma/resta, slt y multiplicacion
	wire 		[SIZE-1:0]	alucom_w							;	//Resultado de compuertas AND, OR, XOR

	//Asignacion de salida de la ALU segun bit mas significativo de ope
	assign s_o = (ope_i [4]) ? alucom_w : alubas_w	;	
	
	//Intancia de corrimientos 
	alu_shifter 	shifter_u0								(
		.dato_i		(a_i										),
		.shamnt_i	(b_i								[2:0]	),
		.ope_i		(ope_i							[1:0]	),
		.dato_o		(alucom_w								)
	);
	
	//Instancia de operaciones logicas, suma/resta y menor que
	alu_base			arithmetic_u0							(
		.a_i			(a_i										),
		.b_i			(b_i										),
		.ope_i		(ope_i							[3:0]	),
		.s_o			(alubas_w								),
		.c_o			(c_o										)
	);
	
endmodule	