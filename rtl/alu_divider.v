module alu_divider (dividend, divisor, quotient, divide_by_zero);
    input      [3:0] dividend, divisor;
    output reg [3:0] quotient;           //for the person taking this alu_divider block, do not forget zero exnetion at arthimetic unit 
    output reg       divide_by_zero;

    integer i;
    reg [4:0] remainder;                 // 5-bit remainder to hold shifted dividend bit without overflow

    always @(*) 
    begin
	
	quotient = 4'd0;
	divide_by_zero = 1'b0;
	remainder = 5'd0;

        if (divisor == 4'd0) 
        begin
            quotient = 4'd0;
            divide_by_zero = 1'b1;
        end
		
        else 
        begin

            for (i = 3; i >= 0; i = i - 1) 
            begin
                remainder = {remainder[3:0], dividend[i]};
                if (remainder >= {1'b0, divisor}) 
                begin
                    remainder   = remainder - {1'b0, divisor};
                    quotient[i] = 1'b1;
                end
            end
        end
    end
endmodule