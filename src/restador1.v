/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    RESTADOR								      //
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

module restador1(
	input		a_i									,	//Entrada A
	input		b_i									,	//Entrada B
	input		c_i									,	//Acarreo de entrada 
	input		inv_i									,	//Señal de inversion para complemento a 1
	output	s_o									,	//Resultado de suma
	output	c_o										//Acarreo de salida
);

	//Declaracion de señales internas
	wire		b_nw									;	//Para B negada 
	wire		newb_w								;	//Nueva B para la intancia
	
	//Asignacion de señales internas 
	assign b_nw 	= ~b_i						;	//Asignamos el valor de B negada
	assign newb_w 	= (inv_i) ? b_nw : b_i	;	//Operador ternario para saber si usamos a B o a su complemento
	
	//Instancia de nuestro sumador de 1 bit
	sumadorC 	sumadorCv						(
		.a_i		(a_i								),
	   .b_i		(newb_w							),
	   .c_i		(c_i								),
	   .s_o		(s_o								),
	   .c_o		(c_o								)
	);

endmodule	