
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/11/2026 06:53:45 PM
// Design Name: 
// Module Name: alu8_tb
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


`timescale 1ns/1ps

module tb_alu8;

reg [7:0] A;
reg [7:0] B;
reg [2:0] op;

wire [7:0] Y;

integer i;

alu8 uut(
    .A(A),
    .B(B),
    .op(op),
    .Y(Y)
);

initial begin

    A = 8'd10;
    B = 8'd5;

    op = 3'b000; #20; // ADD
    op = 3'b001; #20; // SUB
    op = 3'b010; #20; // AND
    op = 3'b011; #20; // OR
    op = 3'b100; #20; // XOR
    op = 3'b101; #20; // NOT
    op = 3'b110; #20; // LSHIFT
    op = 3'b111; #20; // RSHIFT

    for(i = 0; i < 20; i = i + 1)
    begin
        A = $random;
        B = $random;
        op = $random % 8;
        #20;
    end

    #50;
    $finish;

end

initial begin
    $monitor("Time=%0t A=%d B=%d OP=%b Y=%d",
              $time, A, B, op, Y);
end

endmodule
