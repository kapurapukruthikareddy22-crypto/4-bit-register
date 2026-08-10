`timescale 1ns/1ps

module register_4bit (
    input  wire clk,
    input  wire reset,
    input  wire load,
    input  wire [3:0] D,
    output reg [3:0] Q
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 4'b0000;
        else if (load)
            Q <= D;
        else
            Q <= Q;
    end

endmodule