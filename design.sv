// Code your design here
module alu_8bit (
    input  [7:0] A,          // First 8-bit operand
    input  [7:0] B,          // Second 8-bit operand
    input  [2:0] ALU_Sel,    // 3-bit operation selector
    output reg [7:0] ALU_Out,// 8-bit result
    output reg CarryOut,     // Carry/Borrow flag
    output Zero              // High (1) when ALU_Out is 0
);

    wire [8:0] tmp_add;
    wire [8:0] tmp_sub;

    // 9-bit wires to capture the 9th carry/borrow bit
    assign tmp_add = {1'b0, A} + {1'b0, B};
    assign tmp_sub = {1'b0, A} - {1'b0, B};

    always @(*) begin
        CarryOut = 1'b0; // Default carry is 0
        case (ALU_Sel)
            3'b000: begin // Addition
                ALU_Out  = tmp_add[7:0];
                CarryOut = tmp_add[8];
            end
            3'b001: begin // Subtraction
                ALU_Out  = tmp_sub[7:0];
                CarryOut = tmp_sub[8];
            end
            3'b010: ALU_Out = A & B;      // Bitwise AND
            3'b011: ALU_Out = A | B;      // Bitwise OR
            3'b100: ALU_Out = A ^ B;      // Bitwise XOR
            3'b101: ALU_Out = A << 1;     // Logical Left Shift
            default: ALU_Out = 8'b00000000;
        endcase
    end

    // Zero flag becomes 1 if all 8 bits of ALU_Out are 0
    assign Zero = (ALU_Out == 8'b00000000) ? 1'b1 : 1'b0;

endmodule
