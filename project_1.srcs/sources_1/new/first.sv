
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/06/2026 09:17:31 AM
// Design Name: 
// Module Name: first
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


module first (
    input  logic clk_p,
    input  logic clk_n,
    input  logic reset,
    output logic [3:0] led
);

    logic clk;   // single-ended internal clock
    logic [27:0] counter;

    // Differential clock buffer
    IBUFDS #(
        .DIFF_TERM("TRUE"),
        .IBUF_LOW_PWR("FALSE")
    ) ibufds_inst (
        .I (clk_p),
        .IB(clk_n),
        .O (clk)
    );

    always_ff @(posedge clk) begin
        if (reset) begin
            counter <= '0;
            led     <= '0;
        end else begin
            counter <= counter + 1;
            led     <= counter[27:24];
        end
    end

endmodule

