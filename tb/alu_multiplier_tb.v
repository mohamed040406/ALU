`timescale 1ns / 1ps

module alu_multiplier_tb;
    reg  [3:0] a, b;
    wire [7:0] product;

    integer j, k;
    reg [7:0] expected_product;
    integer errors;

    alu_multiplier multiplier_dut (a, b, product);

    initial begin
        errors = 0;

        for (j = 0; j < 16; j = j + 1) begin      // a iterations
            a = j[3:0];
            for (k = 0; k < 16; k = k + 1) begin  // b iterations
                b = k[3:0];
                #10;

                expected_product = a * b;         

                if (product !== expected_product) 
				begin
                    $display("FAIL | a=%b b=%b | got=%b expected=%b", a, b, product, expected_product);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 256 alu_multiplier test cases verified with 0 errors.");
        else
            $display("DONE: %0d errors found.", errors);

        $stop;
    end
endmodule