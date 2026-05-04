module alu_tb;
    reg [31:0] a, b;
    reg [2:0] opcode;
    wire [31:0] result;
    wire zero_flag;

    alu uut(.a(a), .b(b), .opcode(opcode), .result(result), .zero_flag(zero_flag));

    initial begin
        $display("ALU Verification Testbench");
        
        // ADD
        a = 32'd10; b = 32'd5; opcode = 3'b000;
        #10; $display("ADD: %0d + %0d = %0d", a, b, result);
        
        // SUB
        a = 32'd10; b = 32'd5; opcode = 3'b001;
        #10; $display("SUB: %0d - %0d = %0d", a, b, result);
        
        // AND
        a = 32'hFF; b = 32'h0F; opcode = 3'b010;
        #10; $display("AND: %0h & %0h = %0h", a, b, result);
        
        // OR
        a = 32'hF0; b = 32'h0F; opcode = 3'b011;
        #10; $display("OR: %0h | %0h = %0h", a, b, result);
        
        // XOR
        a = 32'hFF; b = 32'hFF; opcode = 3'b100;
        #10; $display("XOR: %0h ^ %0h = %0h", a, b, result);
        
        // Zero flag test
        a = 32'd0; b = 32'd0; opcode = 3'b000;
        #10; $display("ZERO FLAG: %0b", zero_flag);
        
        $finish;
    end
endmodule
