```verilog
// 8-Bit ALU Design
// Performs arithmetic and logical operations

module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] sel,
    output reg [7:0] Y
);

always @(*) begin
    case (sel)

        4'b0000: Y = A + B;     // Addition
        4'b0001: Y = A - B;     // Subtraction
        4'b0010: Y = A & B;     // AND
        4'b0011: Y = A | B;     // OR
        4'b0100: Y = A ^ B;     // XOR
        4'b0101: Y = ~A;         // NOT
        4'b0110: Y = A << 1;     // Shift Left
        4'b0111: Y = A >> 1;     // Shift Right
        4'b1000: Y = A + 1;      // Increment
        4'b1001: Y = A - 1;      // Decrement

        default: Y = 8'b00000000;

    endcase
end

endmodule
```
