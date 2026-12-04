module alu_multiplier (a, b, product);
    input      [3:0] a, b;
    output reg [7:0] product;

    integer i;
    reg [8:0] accumulator; // [8:4] = 5-bit partial sum (carry + 4 bits), [3:0] = shifted multiplier

    always @(*) 
	begin
        accumulator = {5'd0, b}; 

        for (i = 0; i < 4; i = i + 1) 
		begin
            if (accumulator[0] == 1'b1)
                accumulator[8:4] = accumulator[8:4] + {1'b0, a}; 

            accumulator= accumulator>> 1; 
        end

        product = accumulator[7:0];
    end
endmodule