`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2021 05:36:19 PM
// Design Name: 
// Module Name: shift_reg
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module shift_reg#(
                  parameter DELAY_WIDTH = 24
                  )
               (
                 input nreset,
                 input clk,
                 input  D_in,
                 output  sr_out );
    
    reg [DELAY_WIDTH-1:0] sr_reg;
    
    always @ (posedge clk or negedge nreset)
    begin
        if (!nreset)
        begin
            sr_reg <= 0;
        end
        else 
        begin
            sr_reg <= {sr_reg[DELAY_WIDTH-2:0], D_in};  // Shift left and insert D_in at LSB
        end
    end
    
    assign sr_out = sr_reg[DELAY_WIDTH-1];  // Output the MSB (oldest bit)
    
endmodule
