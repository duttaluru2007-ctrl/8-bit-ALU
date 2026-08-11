```verilog
// Testbench for 8-Bit ALU

`timescale 1ns/1ps

module alu_8bit_tb;

    reg [7:0] A;
    reg [7:0] B;
    reg [3:0] sel;
    wire [7:0] Y;

    // Instantiate ALU
    alu_8bit uut (
        .A(A),
        .B(B),
        .sel(sel),
        .Y(Y)
    );

    initial begin

        $display("------------------------------------------------");
        $display("              8-BIT ALU SIMULATION             ");
        $display("------------------------------------------------");
        $display(" Time   A       B      SEL       Y");
        $display("------------------------------------------------");

        A = 8'd25;
        B = 8'd10;

        sel = 4'b0000;
        #10;
        $display("%4t   %3d     %3d    ADD      %3d", 
                 $time, A, B, Y);

        sel = 4'b0001;
        #10;
        $display("%4t   %3d     %3d    SUB      %3d", 
                 $time, A, B, Y);

        sel = 4'b0010;
        #10;
        $display("%4t   %3d     %3d    AND      %3d", 
                 $time, A, B, Y);

        sel = 4'b0011;
        #10;
        $display("%4t   %3d     %3d    OR       %3d", 
                 $time, A, B, Y);

        sel = 4'b0100;
        #10;
        $display("%4t   %3d     %3d    XOR      %3d", 
                 $time, A, B, Y);

        sel = 4'b0101;
        #10;
        $display("%4t   %3d     %3d    NOT      %3d", 
                 $time, A, B, Y);

        sel = 4'b0110;
        #10;
        $display("%4t   %3d     %3d    SHL      %3d", 
                 $time, A, B, Y);

        sel = 4'b0111;
        #10;
        $display("%4t   %3d     %3d    SHR      %3d", 
                 $time, A, B, Y);

        sel = 4'b1000;
        #10;
        $display("%4t   %3d     %3d    INC      %3d", 
                 $time, A, B, Y);

        sel = 4'b1001;
        #10;
        $display("%4t   %3d     %3d    DEC      %3d", 
                 $time, A, B, Y);

        $display("------------------------------------------------");

        $finish;
    end

endmodule
```
