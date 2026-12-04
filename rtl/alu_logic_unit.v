module alu_logic_unit (op, a, b, logic_y);
    input      [2:0] op;
    input      [3:0] a, b;
    output reg [7:0] logic_y;

    always @(*) begin
        case (op)
            3'b000: logic_y = {4'b0000, ~a};            // a (1's complement)
            3'b001: logic_y = {4'b0000, (~b + 4'd1)};   // b (2's complement)
            3'b010: logic_y = {4'b0000, (a & b)};       // AND
            3'b011: logic_y = {4'b0000, (a ^ b)};       // XOR
            3'b100: logic_y = {4'b0000, ~(a & b)};      // NAND
            3'b101: logic_y = {4'b0000, ~(a ^ b)};      // XNOR
            3'b110: logic_y = {4'b0000, ~(a | b)};      // NOR
            3'b111: logic_y = {4'b0000, (a | b)};       // OR
	        default : logic_y = 8'd0;                   // unreachable, but keeps X out of sim
        endcase
    end
endmodule