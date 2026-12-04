`timescale 1ns / 1ps

module alu_divider_tb;
    reg  [3:0] dividend, divisor;
    wire [3:0] quotient;
    wire       divide_by_zero;

    integer j, k;
    reg [3:0] expected_quotient;
    reg       expected_div_zero;
    integer errors;

    alu_divider divider_dut (dividend, divisor, quotient, divide_by_zero);

    initial begin
        errors = 0;

        for (j = 0; j < 16; j = j + 1)      // dividend iterations
        begin
            dividend = j[3:0];
            for (k = 0; k < 16; k = k + 1)  // divisor iterations
            begin
                divisor = k[3:0];
                #10;

                if (divisor == 4'd0)
                begin
                    expected_quotient = 4'd0;
                    expected_div_zero = 1'b1;
                end
                else
                begin
                    expected_quotient = dividend / divisor;
                    expected_div_zero = 1'b0;
                end

                if ((quotient !== expected_quotient) || (divide_by_zero !== expected_div_zero))
                begin
                    $display("FAIL | dividend=%b divisor=%b | got q=%b dz=%b | expected q=%b dz=%b", dividend, divisor, quotient, divide_by_zero, expected_quotient, expected_div_zero);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 256 alu_divider test cases verified with 0 errors.");
        else
            $display("DONE: %0d errors found.", errors);

        $stop;
    end
endmodule