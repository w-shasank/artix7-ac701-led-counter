`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/06/2026 09:32:25 AM
// Design Name: 
// Module Name: first_tb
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

module first_tb;

    logic clk = 0;
    logic reset = 1;
    logic [3:0] led;

    first dut (
        .clk   (clk),
        .reset (reset),
        .led   (led)
    );

    // 200 MHz clock
    always #2.5 clk = ~clk;

    initial begin
        #50  reset = 0;
        #2000;
        $stop;
    end

endmodule
