`timescale 1ns/10ps
// one operand: compares the register we read with the registers EX and MEM will write
module Forward_Select (Forward, A, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);
	output logic [1:0] Forward;
	input logic [4:0] A, EX_Aw, MEM_Aw;
	input logic EX_RegWrite, MEM_RegWrite;
	logic [4:0] EX_Same, MEM_Same;
	logic EX_Low_Same, MEM_Low_Same, A_Low_Ones, Not_X31;
	logic EX_Hit, MEM_Hit, Not_EX_Hit;

	//xnor every bit, 1 means the bit matches
	genvar i;
	generate
		for(i = 0; i < 5; i++) begin : Compare
			xnor #0.05 EX_bit (EX_Same[i], A[i], EX_Aw[i]);
			xnor #0.05 MEM_bit (MEM_Same[i], A[i], MEM_Aw[i]);
		end
	endgenerate

	and #0.05 EX_Low (EX_Low_Same, EX_Same[0], EX_Same[1], EX_Same[2], EX_Same[3]);
	and #0.05 MEM_Low (MEM_Low_Same, MEM_Same[0], MEM_Same[1], MEM_Same[2], MEM_Same[3]);

	//X31 is always zero so never forward it (if A matches Aw, checking A is the same as checking Aw)
	and #0.05 A_Low (A_Low_Ones, A[0], A[1], A[2], A[3]);
	nand #0.05 X31_Check (Not_X31, A_Low_Ones, A[4]);

	//EX hit: all 5 bits match, EX writes a register, and it is not X31
	and #0.05 EX_Match (EX_Hit, EX_Low_Same, EX_Same[4], EX_RegWrite, Not_X31);
	and #0.05 MEM_Match (MEM_Hit, MEM_Low_Same, MEM_Same[4], MEM_RegWrite, Not_X31);

	//EX is newer so it has priority over MEM
	not #0.05 EX_Miss (Not_EX_Hit, EX_Hit);
	assign Forward[0] = EX_Hit;
	and #0.05 MEM_Only (Forward[1], MEM_Hit, Not_EX_Hit);

endmodule

module Forward_Select_testbench;
	logic [1:0] Forward;
	logic [4:0] A, EX_Aw, MEM_Aw;
	logic EX_RegWrite, MEM_RegWrite;
	logic [1:0] expected;
	integer errors = 0;

	Forward_Select dut (Forward, A, EX_Aw, EX_RegWrite, MEM_Aw, MEM_RegWrite);

	integer k;
	initial begin
		//try every input combination
		for(k = 0; k < 2**17; k++) begin
			{A, EX_Aw, MEM_Aw, EX_RegWrite, MEM_RegWrite} = k;
			#1;
			if (EX_RegWrite && EX_Aw == A && A != 5'd31) expected = 2'b01;
			else if (MEM_RegWrite && MEM_Aw == A && A != 5'd31) expected = 2'b10;
			else expected = 2'b00;
			if (Forward !== expected) errors++;
		end
		$display("Forward_Select: %0d errors", errors);
	end
endmodule
