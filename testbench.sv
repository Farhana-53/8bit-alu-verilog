`timescale 1ns / 1ps

module tb_alu_8bit;

    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] ALU_Sel;
    wire [7:0] ALU_Out;
    wire CarryOut;
    wire Zero;

    alu_8bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .CarryOut(CarryOut),
        .Zero(Zero)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_8bit);

        $display("Time | Sel |  A  |  B  | ALU_Out | Carry | Zero");
        $monitor("%4t | %b | %3d | %3d |   %3d   |   %b   |  %b",
                 $time, ALU_Sel, A, B, ALU_Out, CarryOut, Zero);

        // Test 1: Addition (15 + 10 = 25)
        A = 8'd15; B = 8'd10; ALU_Sel = 3'b000; #10;

        // Test 2: Addition with Carry (250 + 10 = 4, Carry = 1)
        A = 8'd250; B = 8'd10; ALU_Sel = 3'b000; #10;

        // Test 3: Subtraction resulting in Zero (20 - 20 = 0, Zero = 1)
        A = 8'd20; B = 8'd20; ALU_Sel = 3'b001; #10;

        // Test 4: Bitwise AND
        A = 8'b11001010; B = 8'b10101100; ALU_Sel = 3'b010; #10;

        // Test 5: Bitwise OR
        ALU_Sel = 3'b011; #10;

        // Test 6: Bitwise XOR
        ALU_Sel = 3'b100; #10;

        // Test 7: Logical Left Shift
        A = 8'd5; ALU_Sel = 3'b101; #10;

        $finish;
    end

endmodule
