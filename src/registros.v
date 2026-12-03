/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    REGISTROS PARA ENTRADAS 		      //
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

module registros#(
	parameter SIZE = 8
)(
	input 								clk_i			,
	input 								load_i		,
	input 			[SIZE - 1:0]	data_i		,
	output 	reg	[SIZE - 1:0] 	a_o			,	
	output 	reg	[SIZE - 1:0] 	b_o	
);	

	always@(posedge clk_i)
	begin 
		if(!load_i)
		begin 
			a_o <= data_i			;
		end
		else 
		begin
			b_o <= data_i			;
		end
	end 
	
endmodule 