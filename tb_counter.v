`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 13:00:43
// Design Name: 
// Module Name: tb_counter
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


module tb_counter;
    reg clk =0;
    reg reset , enable, load;
    reg  [3:0] load_val, max_count;
    wire [3:0] q;
    wire       done; 
    
    counter #(.Width(4)) uut(
        .clk(clk), .reset(reset), .enable(enable),
        .load(load), .load_val(load_val), .max_count(max_count),
        .q(q), .done(done)
    );
    
    always #5 clk = ~clk;
    
    initial begin
        reset = 1; enable = 1; load = 0; load_val = 4'd0; max_count = 4'd5;
        #20;
        reset = 0;
        #80;
        enable = 0;
        #30;
        load = 1;load_val = 4'd3;
        #10;
        load = 0 ; enable = 1;
        #80;
        reset = 1;
        #20;
        enable = 0; 
        
        $finish;
    end
    
    
endmodule
