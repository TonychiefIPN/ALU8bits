/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    SUMADOR/RESTADOR 8 BITS			      //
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

module sumres_8(
	input		[7:0]	a_i								,	//Entrada A
	input		[7:0]	b_i								,	//Entrada B
	input				c_i								,	//Acarreo de entrada 
	input				inv_i								,	//Señal de inversion para complemento a 1
	output	[7:0]	s_o								,	//Resultado de suma
	output			c_o									//Acarreo de salida
);

	//Declaracion de señales internas (acarreos
	wire 		[8:0] carries_w						;

	//Asignacion de señales internas 
	assign	carries_w [0]	=	c_i				;
	assign	c_o				= 	carries_w [8]	;
	
	//Instancias del sumador/restador
	restador1	restador1v0							(					
		.a_i		(a_i								[0]),	
	   .b_i		(b_i								[0]),
	   .c_i		(carries_w 						[0]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[0]),
	   .c_o		(carries_w 						[1])
	);					
						
	restador1	restador1v1							(					
		.a_i		(a_i								[1]),	
	   .b_i		(b_i								[1]),
	   .c_i		(carries_w 						[1]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[1]),
	   .c_o		(carries_w 						[2])
	);					
						
	restador1	restador1v2							(					
		.a_i		(a_i								[2]),	
	   .b_i		(b_i								[2]),
	   .c_i		(carries_w 						[2]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[2]),
	   .c_o		(carries_w 						[3])
	);					
						
	restador1	restador1v3							(					
		.a_i		(a_i								[3]),	
	   .b_i		(b_i								[3]),
	   .c_i		(carries_w 						[3]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[3]),
	   .c_o		(carries_w 						[4])
	);					
						
	restador1	restador1v4							(					
		.a_i		(a_i								[4]),	
	   .b_i		(b_i								[4]),
	   .c_i		(carries_w 						[4]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[4]),
	   .c_o		(carries_w 						[5])
	);					
						
	restador1	restador1v5							(					
		.a_i		(a_i								[5]),	
	   .b_i		(b_i								[5]),
	   .c_i		(carries_w 						[5]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[5]),
	   .c_o		(carries_w 						[6])
	);					
						
	restador1	restador1v6							(					
		.a_i		(a_i								[6]),	
	   .b_i		(b_i								[6]),
	   .c_i		(carries_w 						[6]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[6]),
	   .c_o		(carries_w 						[7])
	);					
						
	restador1	restador1v7							(					
		.a_i		(a_i								[7]),	
	   .b_i		(b_i								[7]),
	   .c_i		(carries_w 						[7]),
	   .inv_i	(inv_i								),
	   .s_o		(s_o								[7]),
	   .c_o		(carries_w 						[8])
	);
	
endmodule	