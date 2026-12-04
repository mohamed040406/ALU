`timescale 1ns / 1ps

module alu_logic_unit_tb;
    reg  [2:0] op;
    reg  [3:0] a, b;
    wire [7:0] logic_y;

    integer i, j, k;
    reg [7:0] expected_y;
    integer errors;

    alu_logic_unit LogicUnit_dut (op, a, b, logic_y);

    initial begin
        errors = 0;

        // Sweep all logic opcodes and all 256 a and b 
        for (i = 0; i <= 7; i = i + 1)          //opcodes iterations        
		begin
            op = i[2:0];
            for (j = 0; j < 16; j = j + 1)      //a iterations
			begin
                a = j[3:0];
                for (k = 0; k < 16; k = k + 1)  //b iterations
				begin
                    b = k[3:0];
                    #10;
                    case (op)
						3'b000: expected_y = {4'b0000, (4'b1111 - a)};              // NOT a (15 - a)
						3'b001: expected_y = {4'b0000, (4'd15 - b + 4'd1)};         // 2's complement of b
						3'b010: expected_y = {4'b0000, (a & b)};                    // AND
						3'b011: expected_y = {4'b0000, ((a | b) & ~(a & b))};       // XOR
						3'b100: expected_y = {4'b0000, (~a | ~b)};                  // NAND (De Morgan)
						3'b101: expected_y = {4'b0000, ((a & b) | (~a & ~b))};      // XNOR
						3'b110: expected_y = {4'b0000, (~a & ~b)};                  // NOR (De Morgan)
						3'b111: expected_y = {4'b0000, ~(~a & ~b)};                 // OR (De Morgan)
						default: expected_y = 8'd0;
                    endcase
					
					//self checking + waveform checking

                    if (logic_y !== expected_y) //!== for X and Z states as well
					begin
                        $display("FAIL | op=%b a=%b b=%b | got=%b expected=%b", op, a, b, logic_y, expected_y);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 2,048 LogicUnit test cases verified with 0 errors.");
        else
            $display("DONE: %0d errors found.", errors);

        $stop;
    end
endmodule
