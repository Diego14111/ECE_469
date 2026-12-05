`timescale 1ns/10ps
module alu (A, B, cntrl, result, negative, zero, overflow, carry_out);
	output logic [63:0] result;
	output logic negative, zero, overflow, carry_out;
	input logic [63:0] A, B;
	input logic [2:0] cntrl;
	logic [7:0] [63:0] out;
	logic [1:0] temp_overflow, temp_carry_out;
	
	or #50 Pass_B [63:0] (out[0], B, {64{1'b0}});
	ALU_Add ALU_2 (out [2], temp_overflow[0], temp_carry_out[0], A, B);
	ALU_Subtract ALU_3 (out [3], temp_overflow[1], temp_carry_out[1], A, B);
	and #50 ANDER [63:0] (out[4], A, B); //AND
	or #50 OR_1 [63:0] (out[5], A, B); //OR
	xor #50 XOR_1 [63:0] (out[6], A, B); //XOR
	
	mux_8by1 Result (result, cntrl, out, 1'b1);
	and #50 negative_checker (negative, result[63], 1'b1);
	Zero_Checker Z (zero, result);
	
	wire add_select, sub_select;

	and #50 add_decoder (add_select, ~cntrl[2], cntrl[1], ~cntrl[0]);
	and #50 sub_decoder (sub_select, ~cntrl[2], cntrl[1], cntrl[0]);

	wire ov_add, ov_sub;
	wire co_add, co_sub;

	and #50 ov1 (ov_add, temp_overflow[0], add_select);
	and #50 ov2 (ov_sub, temp_overflow[1], sub_select);

	and #50 co1 (co_add, temp_carry_out[0], add_select);
	and #50 co2 (co_sub, temp_carry_out[1], sub_select);

	or #50 ov_final (overflow, ov_add, ov_sub);
	or #50 co_final (carry_out, co_add, co_sub);
	
endmodule 

module alu_testbench;
	logic [63:0] result;
	logic negative, zero, overflow, carry_out;
	logic [63:0] A, B;
	logic [2:0] cntrl;
	logic [64:0] sum;
	logic carry_over, overflow_r;
	
	alu dut (A, B, cntrl, result, negative, zero, overflow, carry_out);
	
	parameter delay = 100000;
	
	integer i;
	initial begin
		$display("%t testing PASS_B operations", $time);
		cntrl[2] = 0;
		cntrl[1] = 0;
		cntrl[0] = 0;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			#(delay);
			if (result == B && negative == B[63] && zero == (B == '0))
				$display("Pass");
			else
				$display("Fail");
		end
		
		$display("%t testing ALU_ADD operations", $time);
		cntrl[2] = 0;
		cntrl[1] = 1;
		cntrl[0] = 0;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			sum = {1'b0, A} + {1'b0, B};
			carry_over = sum[64];
			overflow_r = (A[63] == B[63]) && (sum[63] != A[63]);
			#(delay);
			if (result == (A + B) && negative == result[63] && zero == (result == '0) && carry_out == carry_over && overflow == overflow_r)
				$display("Pass");
			else
				$display("Fail");
		end
		
		$display("%t testing ALU_SUBTRACT operations", $time);
		cntrl[2] = 0;
		cntrl[1] = 1;
		cntrl[0] = 1;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			sum = {1'b0, A} + {1'b0, ~B} + 65'd1;
			carry_over = sum[64];
			overflow_r = (A[63] != B[63]) && (sum[63] != A[63]);
			#(delay);
			if (result == (A - B) && negative == result[63] && zero == (result == '0) && carry_out == carry_over && overflow == overflow_r)
				$display("Pass");
			else
				$display("Fail");
		end
		
		$display("%t testing ALU_AND operations", $time);
		cntrl[2] = 1;
		cntrl[1] = 0;
		cntrl[0] = 0;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			#(delay);
			if (result == (A & B) && negative == result[63] && zero == (result == '0))
				$display("Pass");
			else
				$display("Fail");
		end
		
		$display("%t testing ALU_OR operations", $time);
		cntrl[2] = 1;
		cntrl[1] = 0;
		cntrl[0] = 1;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			#(delay);
			if (result == (A | B) && negative == result[63] && zero == (result == '0))
				$display("Pass");
			else
				$display("Fail");
		end
		
		$display("%t testing ALU_OR operations", $time);
		cntrl[2] = 1;
		cntrl[1] = 1;
		cntrl[0] = 0;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; B = {$random(), $random()};
			#(delay);
			if (result == (A ^ B) && negative == result[63] && zero == (result == '0))
				$display("Pass");
			else
				$display("Fail");
		end
	end
endmodule 