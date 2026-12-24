`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 12:38:06
// Design Name: 
// Module Name: counter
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


module counter#(
    parameter Width = 8
    )(
    input clk,reset,enable,load,
    input [Width-1:0] load_val,
    input [Width-1:0] max_count,
    output reg [Width-1:0] q,
    output reg done

    );
    always @(posedge clk)begin
        if(reset)
        begin
            q <= {Width{1'd0}} ;
            done = 1'b0;
        end else if(load)
            begin
                q <= load_val;  
                done = 1'b0;
            end 
            else if(enable)
                begin
                if(q >= max_count)
                    begin
                        q <= {Width{1'd0}};
                        done <= 1'b1;
                    end 
                        else 
                            begin 
                                q<= q + 1'b1;
                                done <= 1'b0;
                             end
                        end else 
                    done <= 1'b0;
            end
                       

endmodule
