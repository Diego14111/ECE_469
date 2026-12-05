`timescale 1ns/10ps
// picks where Da and Db come from in RF
// 00 = regfile, 01 = EX stage result, 10 = MEM stage result (EX wins if both match)
module Forwarding_Unit (ForwardA, ForwardB, Aa, Ab, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);
	output logic [1:0] ForwardA, ForwardB;
	input logic [4:0] Aa, Ab, EX_Aw, MEM_Aw;
	input logic EX_RegWrite, MEM_RegWrite;

	Forward_Select Select_A (ForwardA, Aa, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);
	Forward_Select Select_B (ForwardB, Ab, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);

endmodule

module Forwarding_Unit_testbench;
	logic [1:0] ForwardA, ForwardB;
	logic [4:0] Aa, Ab, EX_Aw, MEM_Aw;
	logic EX_RegWrite, MEM_RegWrite;
	logic [1:0] expected_A, expected_B;
	integer errors = 0;

	Forwarding_Unit dut (ForwardA, ForwardB, Aa, Ab, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);

	function automatic logic [1:0] expected (input logic [4:0] A);
		if (EX_RegWrite && EX_Aw == A && A != 5'd31) return 2'b01;
		else if (MEM_RegWrite && MEM_Aw == A && A != 5'd31) return 2'b10;
		else return 2'b00;
	endfunction

	integer k;
	initial begin
		//try every Aa, EX_Aw, MEM_Aw and RegWrite combination, Ab gets a shuffled value
		for(k = 0; k < 2**17; k++) begin
			{Aa, EX_Aw, MEM_Aw, EX_RegWrite, MEM_RegWrite} = k;
			Ab = Aa ^ EX_Aw[2:0];
			#1;
			expected_A = expected(Aa);
			expected_B = expected(Ab);
			if (ForwardA !== expected_A || ForwardB !== expected_B) errors++;
		end
		$display("Forwarding_Unit: %0d errors", errors);
	end
endmodule
