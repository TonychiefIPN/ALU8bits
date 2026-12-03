/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    SUMADOR COMPLETO					      //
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

module sumadorC(
	input 	a_i						,	//Entrada A
	input 	b_i						,	//Entrada B	
	input 	c_i						,	//Acarreo de entrada
	output	s_o						,	//Resultado de suma
	output	c_o							//Acarreo de salida
);

	//Asignacion para la suma segun tabla de verdad
	assign s_o = a_i ^ b_i ^ c_i	;
	
	//Asignacion para el acarreo de salida segun tabla de verdad
	assign c_o = (a_i & b_i) | (a_i & c_i) | (b_i & c_i);
	
endmodule	