`timescale 1ns/10ps
`include "Flip_Flop_Structs.svh"
`include "Five_Stage_CPU_Struct.svh"
module Five_Stage_CPU (clk, reset);
	input logic reset, clk;
    IF_Stage_Struct IF_Current;
    IF_Stage_Struct IF_Saved;
    IF_Stage IF;

    RF_Stage_Struct RF_Current;
    RF_Stage_Struct RF_Saved;
    RF_Stage RF;

    EX_Stage_Struct EX_Current;
    EX_Stage_Struct EX_Saved;
    EX_Stage EX;

    MEM_Stage_Struct MEM_Current;
    MEM_Stage_Struct MEM_Saved;
    MEM_Stage MEM;

    // -------------------------------------- IF Stage ---------------------------------------------------------------------------------------
    ALU_Add PC_Adder (IF.next_PC, IF.Overflow_Null, IF.Carry_Null, IF.PC, 64'd4); // PC + 4

    instructmem Instructions (IF.PC, IF.Instructions, clk);

    //picks the next PC, branches are decided in RF so the instruction after a branch always runs (branch delay slot)
    mux_2by1 #(64) Branch_Mux (IF.PC_or_Target, RF.Branch_Taken, IF.next_PC, RF.Adder_out_1, 1'b1); // PC + 4 or branch target
    mux_2by1 #(64) BR_Mux (IF.Choosen_PC, RF.RdtoPC, IF.PC_or_Target, RF.Db_Forwarded, 1'b1);     // BR jumps to the forwarded Db

    Flip_Flop_For_Loop #(64) PCNEXT (IF.PC, IF.Choosen_PC, reset, clk);
    //Instrcution fetch


    assign IF_Current.PC = IF.PC;
    assign IF_Current.Instructions = IF.Instructions;

    IF_Instruction_Fetch Saved1 (IF_Saved, IF_Current, reset, clk);
    
    // -------------------------------------RF Stage --------------------------------------------------------------------------------------
    //Take out the instruction from IF to internal
    assign RF.Instructions = IF_Saved.Instructions;
    assign RF.PC = IF_Saved.PC;
    assign RF.Null = 64'b0;

    //B.LT uses the flags from EX (new_ flags) so an ADDS/SUBS right before it still works
    Control_Logic C1 (RF.ALU_OP, RF.RegALU, RF.memtoReg, RF.to_PC, RF.Flag_enable, RF.BL, RF.RdtoReg, RF.WrEn, RF.Read_enable, RF.RegWrite, RF.RdtoPC, RF.Instructions, RF.zero, EX.new_negative, EX.new_overflow);

    //Regfile
    assign RF.Rd = RF.Instructions [4:0];
	assign RF.Rn = RF.Instructions [9:5];
	assign RF.Rm = RF.Instructions [20:16];
	assign RF.Aa = RF.Rn;
    mux_2by1 #(5) Mux1 (RF.Aw, RF.BL, RF.Rd, 5'd30, 1'b1);
	mux_2by1 #(5) Mux2 (RF.Ab, RF.RdtoReg, RF.Rm, RF.Rd, 1'b1);
    //regfile writes on the falling edge so RF reads the value WB writes in the same cycle
    not #0.05 Invert_Clk (RF.clk_n, clk);
	regfile REGFILE (RF.Da, RF.Db, MEM_Saved.Dw, RF.Aa, RF.Ab, MEM_Saved.Aw, MEM_Saved.RegWrite, RF.clk_n);

    //forwarding from EX and MEM
    Forwarding_Unit Forward (RF.ForwardA, RF.ForwardB, RF.Aa, RF.Ab, EX.Aw, EX.RegWrite, MEM.Aw, MEM.RegWrite);
    mux_4by1 #(64) Forward_A_Mux (RF.Da_Forwarded, RF.ForwardA, RF.Da, EX.EX_result, MEM.Dw, RF.Null);
    mux_4by1 #(64) Forward_B_Mux (RF.Db_Forwarded, RF.ForwardB, RF.Db, EX.EX_result, MEM.Dw, RF.Null);

    //CBZ checks the forwarded Db
    Zero_Checker CBZ_Check (RF.zero, RF.Db_Forwarded);

    ALU_Add Adder_2 (RF.Adder_out_2, RF.Overflow_Null_2, RF.Carry_Null_2, RF.PC, 64'd4);

    //intermidiates from Data Path
	assign RF.Imm12 = RF.Instructions [21:10];
	Sign_or_Zero_Extender #(12) Sign (RF.Imm12_Zero_Extended, RF.Imm12, 1'b0);

	assign RF.Imm9  = RF.Instructions [20:12];
	Sign_or_Zero_Extender #(9) Sign_1 (RF.Imm9_Sign_Extended, RF.Imm9, 1'b1);

    //intermidiates from PC
	assign RF.Imm19 = RF.Instructions[23:5];
	Shifter #(21, 2) Shift_2 (RF.Imm19_Shifted, {2'b00, RF.Imm19});
	Sign_or_Zero_Extender #(21) Sing_3 (RF.Sign_Extended_Imm19, RF.Imm19_Shifted, 1'b1);

    assign RF.Imm26 = RF.Instructions[25:0];
	Shifter #(28, 2) Shift_1 (RF.Imm26_Shifted, {2'b00, RF.Imm26});
	Sign_or_Zero_Extender #(28) Sing_2 (RF.Sign_Extended_Imm26, RF.Imm26_Shifted, 1'b1);

    //PC path (moved here from EX) ----------------------------------------------------------------------------------------------------------
    mux_4by1 #(64) Mux5 (RF.to_PC_Result, RF.to_PC, 64'd4, RF.Sign_Extended_Imm26, RF.Sign_Extended_Imm19, RF.Null);

    ALU_Add Adder_1 (RF.Adder_out_1, RF.Overflow_Null_1, RF.Carry_Null_1, RF.PC, RF.to_PC_Result);

    //to_PC is 00 when there is no branch
    or #0.05 Taken (RF.Branch_Taken, RF.to_PC[0], RF.to_PC[1]);

    assign RF_Current.Instructions = RF.Instructions;
    assign RF_Current.PC = RF.PC;
    assign RF_Current.Da = RF.Da_Forwarded;
    assign RF_Current.Db = RF.Db_Forwarded;
    assign RF_Current.Aw = RF.Aw;
    assign RF_Current.Imm9_Sign_Extended = RF.Imm9_Sign_Extended;
    assign RF_Current.Imm12_Zero_Extended = RF.Imm12_Zero_Extended;
    assign RF_Current.Adder_out_2 = RF.Adder_out_2;
    assign RF_Current.WrEn = RF.WrEn;
    assign RF_Current.RegWrite = RF.RegWrite;
    assign RF_Current.Flag_enable = RF.Flag_enable;
    assign RF_Current.Read_enable = RF.Read_enable;
    assign RF_Current.RegALU= RF.RegALU;
    assign RF_Current.memtoReg = RF.memtoReg;
    assign RF_Current.ALU_OP = RF.ALU_OP;

    RF_Register_Fetch saved2 (RF_Saved, RF_Current, reset, clk);

    // -------------------- EX stage ---------------------------------------------------------------------------------------------------
    //Pull out saved instructions
    assign EX.Instructions = RF_Saved.Instructions;
    assign EX.PC = RF_Saved.PC;
    assign EX.Da = RF_Saved.Da;
    assign EX.Db = RF_Saved.Db;
    assign EX.Aw = RF_Saved.Aw;
    assign EX.Imm9_Sign_Extended = RF_Saved.Imm9_Sign_Extended;
    assign EX.Imm12_Zero_Extended = RF_Saved.Imm12_Zero_Extended;
    assign EX.Adder_out_2 = RF_Saved.Adder_out_2;
    assign EX.WrEn = RF_Saved.WrEn;
    assign EX.RegWrite = RF_Saved.RegWrite;
    assign EX.Flag_enable = RF_Saved.Flag_enable;
    assign EX.Read_enable = RF_Saved.Read_enable;
    assign EX.RegALU = RF_Saved.RegALU;
    assign EX.memtoReg = RF_Saved.memtoReg;
    assign EX.ALU_OP = RF_Saved.ALU_OP;
    assign EX.Null = 64'b0;

    //Data Path
	mux_4by1 #(64) Mux3 (EX.RegALU_Result, EX.RegALU, EX.Db, EX.Imm12_Zero_Extended, EX.Imm9_Sign_Extended, EX.Null);

    alu ALU1 (EX.ALU_out, EX.negative, EX.zero, EX.overflow, EX.carry_out, EX.Da, EX.RegALU_Result, EX.ALU_OP);

    //Save the Alu's Flags if flag enable is true
	mux_2by1 #(1) overflow_mux (EX.new_overflow, EX.Flag_enable, EX.old_overflow, EX.overflow, 1'b1); //muxes the old zero (aka the zero that we have saved in the flipflop and if the flag is anabled then the newone gets passed into the new flag)
	D_FF overflow_flip_flop (EX.old_overflow, EX.new_overflow, reset, clk); //saves the new flag into a flip flop incase its needed later

	mux_2by1 #(1) negative_mux (EX.new_negative, EX.Flag_enable, EX.old_negative, EX.negative, 1'b1);
	D_FF negative_flip_flop (EX.old_negative, EX.new_negative, reset, clk);

	// Retain all four ADDS/SUBS flags through later instructions.
	mux_2by1 #(1) zero_mux (EX.new_zero, EX.Flag_enable, EX.old_zero, EX.zero, 1'b1);
	D_FF zero_flip_flop (EX.old_zero, EX.new_zero, reset, clk);
	
	mux_2by1 #(1) carry_mux (EX.new_carry_out, EX.Flag_enable, EX.old_carry_out, EX.carry_out, 1'b1);
	D_FF carry_flip_flop (EX.old_carry_out, EX.new_carry_out, reset, clk);

    //BL writes PC + 4 instead of the ALU result, this is what gets forwarded back to RF
    mux_2by1 #(64) BL_Mux (EX.EX_result, EX.memtoReg[1], EX.ALU_out, EX.Adder_out_2, 1'b1);

    assign EX_Current.Db = EX.Db;
    assign EX_Current.Aw = EX.Aw;
    assign EX_Current.ALU_out = EX.ALU_out;
    assign EX_Current.WrEn = EX.WrEn;
    assign EX_Current.RegWrite = EX.RegWrite;
    assign EX_Current.Read_enable = EX.Read_enable;
    assign EX_Current.memtoReg = EX.memtoReg;
    assign EX_Current.Adder_out_2 = EX.Adder_out_2;

    EX_Execute saved3 (EX_Saved, EX_Current, reset, clk);

    //MEM Stage -------------------------------------------------------------------------------------------------------------------------------------------------
    assign MEM.Db = EX_Saved.Db;
    assign MEM.Aw = EX_Saved.Aw;
    assign MEM.ALU_out = EX_Saved.ALU_out;
    assign MEM.WrEn = EX_Saved.WrEn;
    assign MEM.RegWrite = EX_Saved.RegWrite;
    assign MEM.Read_enable = EX_Saved.Read_enable;
    assign MEM.memtoReg = EX_Saved.memtoReg;
    assign MEM.Adder_out_2 = EX_Saved.Adder_out_2;
    assign MEM.Null = 64'b0;

    datamem meme (.address(MEM.ALU_out), .write_enable(MEM.WrEn), .read_enable(MEM.Read_enable), .write_data(MEM.Db), .clk(clk), .xfer_size(4'b1000), .read_data(MEM.read_data));

    //to Rd register (moved here from WB so MEM can forward it)
    mux_4by1 #(64) Mux4 (MEM.Dw, MEM.memtoReg, MEM.ALU_out, MEM.read_data, MEM.Adder_out_2, MEM.Null); //memtoReg Mux

    assign MEM_Current.Dw = MEM.Dw;
    assign MEM_Current.Aw = MEM.Aw;
    assign MEM_Current.RegWrite = MEM.RegWrite;

    MEM_Register_Fetch saved4 (MEM_Saved, MEM_Current, reset, clk);

endmodule


// Same checks as Single_Cycle_CPU_testbench, changed for the pipeline:
// - halt is "B 0" being taken in RF, then a few extra cycles so the last writes reach the regfile
// - test03 and test10 expect X2 = 4 because the branch delay slot also runs
module Five_Stage_CPU_testbench();
	parameter ClockDelay = 100;
	parameter MaxCycles = 10000;
	parameter DrainCycles = 5;
	logic clk, reset;
	logic done = 0, passed = 0;
	logic halted = 0, checks_available = 0;
	integer cycles = 0, errors = 0;
	integer i;
	string benchmark_name;

	Five_Stage_CPU dut (.clk, .reset);

	initial begin
		clk = 0;
		// Let run -all return naturally when the test has completed.
		while (!done) begin
			#(ClockDelay/2);
			if (!done) clk = ~clk;
		end
	end

	task automatic check_reg(input integer index, input logic [63:0] expected);
		if (dut.REGFILE.data_out[index] !== expected) begin
			errors++;
			$display("FAIL X%0d: expected %0d, got %0d", index,
				$signed(expected), $signed(dut.REGFILE.data_out[index]));
		end
	endtask

	task automatic check_mem(input integer address, input logic [63:0] expected);
		logic [63:0] actual;
		integer byte_index;
		for (byte_index = 0; byte_index < 8; byte_index++)
			actual[8*byte_index +: 8] = dut.meme.mem[address + byte_index];
		if (actual !== expected) begin
			errors++;
			$display("FAIL Mem[%0d]: expected %0d, got %0d", address,
				$signed(expected), $signed(actual));
		end
	endtask

	task automatic check_results;
		checks_available = 1;
		check_reg(31, 64'd0);
		if (benchmark_name == "test01_AddiB.arm" || benchmark_name == "./test01_AddiB.arm") begin
			for (integer n = 0; n < 5; n++) check_reg(n, n);
		end
		else if (benchmark_name == "test02_AddsSubs.arm" || benchmark_name == "./test02_AddsSubs.arm") begin
			check_reg(0, 1); check_reg(1, -64'sd1); check_reg(2, 2);
			check_reg(3, -64'sd3); check_reg(4, -64'sd2); check_reg(5, -64'sd5);
			check_reg(6, 0); check_reg(7, -64'sd6);
			if ({dut.EX.old_negative, dut.EX.old_zero, dut.EX.old_overflow, dut.EX.old_carry_out} !== 4'b1001) begin
				errors++;
				$display("FAIL stored flags: expected NZVC = 1001");
			end
		end
		else if (benchmark_name == "test03_CbzB.arm" || benchmark_name == "./test03_CbzB.arm") begin
			check_reg(0, 1); check_reg(1, 0); check_reg(2, 4); // X2 = 4 on the pipeline
			check_reg(3, 1); check_reg(4, 31); check_reg(5, 0);
		end
		else if (benchmark_name == "test04_LdurStur.arm" || benchmark_name == "./test04_LdurStur.arm") begin
			check_reg(0, 1); check_reg(1, 2); check_reg(2, 3); check_reg(3, 8);
			check_reg(4, 11); check_reg(5, 1); check_reg(6, 2); check_reg(7, 3);
			check_mem(0, 1); check_mem(8, 2); check_mem(16, 3);
		end
		else if (benchmark_name == "test05_Blt.arm" || benchmark_name == "./test05_Blt.arm") begin
			check_reg(0, 1); check_reg(1, 1);
		end
		else if (benchmark_name == "test06_BlBr.arm" || benchmark_name == "./test06_BlBr.arm") begin
			check_reg(0, 1); check_reg(1, 0); check_reg(2, 0); check_reg(3, 1);
			check_reg(4, 52); check_reg(5, 64); check_reg(29, 20); check_reg(30, 68);
		end
		else if (benchmark_name == "test10_forwarding.arm" || benchmark_name == "./test10_forwarding.arm") begin
			check_reg(0, 0); check_reg(1, 8); check_reg(2, 4); check_reg(3, 5); // X2 = 4 on the pipeline
			check_reg(4, 7); check_reg(5, 2); check_reg(6, -64'sd2); check_reg(7, -64'sd2);
			check_reg(8, 0); check_reg(9, 1); check_reg(10, -64'sd4);
			check_reg(14, 5); check_reg(15, 8); check_reg(16, 9); check_reg(17, 1); check_reg(18, 99);
			check_mem(0, 8); check_mem(8, 5);
		end
		else if (benchmark_name == "test11_Sort.arm" || benchmark_name == "./test11_Sort.arm") begin
			for (integer n = 0; n < 10; n++) begin
				check_reg(11+n, n+1);
				check_mem(8*n, n+1);
			end
		end
		else if (benchmark_name == "test12_Fibonacci.arm" || benchmark_name == "./test12_Fibonacci.arm") begin
			check_reg(0, 6); check_reg(1, 8); check_reg(28, 8); check_reg(30, 196);
		end
		else checks_available = 0;
	endtask

	initial begin
		reset = 1;
		repeat (2) @(posedge clk);
		@(negedge clk);
		reset = 0;
		benchmark_name = dut.Instructions.benchmark_file;
		if ($value$plusargs("TEST_NAME=%s", benchmark_name)) begin end

		// check in the middle of each cycle (falling edge) when RF has settled
		while (!halted && errors == 0 && cycles < MaxCycles) begin
			@(posedge clk);
			cycles++;
			@(negedge clk);
			if ($isunknown(dut.IF.PC) || $isunknown(dut.IF.Instructions)) begin
				errors++;
				$display("FAIL: unknown PC or instruction at cycle %0d", cycles);
			end
			// Only a B-to-self instruction being taken in RF is a halt.
			if (dut.RF.Instructions === 32'h14000000 && dut.RF.Branch_Taken === 1'b1) halted = 1;
		end
		// let the instructions behind the halt finish WB
		if (halted) repeat (DrainCycles) @(posedge clk);
		#1;
		if (!halted && errors == 0) begin
			errors++;
			$display("FAIL: exceeded MaxCycles = %0d", MaxCycles);
		end
		if (halted && errors == 0) check_results();

		$display("Stored flags: N=%b Z=%b V=%b C=%b",
			dut.EX.old_negative, dut.EX.old_zero, dut.EX.old_overflow, dut.EX.old_carry_out);
		for (i = 0; i < 32; i++)
			$display("X%0d = %0d (0x%h)", i, $signed(dut.REGFILE.data_out[i]), dut.REGFILE.data_out[i]);
		for (i = 0; i < 1024; i += 8)
			if (dut.meme.mem[i] !== 8'bx)
				$display("Mem[%0d] = %0d", i, $signed({
					dut.meme.mem[i+7], dut.meme.mem[i+6], dut.meme.mem[i+5], dut.meme.mem[i+4],
					dut.meme.mem[i+3], dut.meme.mem[i+2], dut.meme.mem[i+1], dut.meme.mem[i]}));
		passed = halted && errors == 0 && checks_available;
		done = 1;
		// cycles = cycles until the halt branch was taken in RF (drain cycles not counted)
		if (passed)
			$display("RESULT: PASS benchmark=%s cycles=%0d", benchmark_name, cycles);
		else if (halted && errors == 0 && !checks_available)
			$display("RESULT: UNVERIFIED benchmark=%s cycles=%0d (add expected results to check_results)", benchmark_name, cycles);
		else
			$display("RESULT: FAIL benchmark=%s cycles=%0d errors=%0d", benchmark_name, cycles, errors);
		// done stops the clock; no breakpoint or simulator exit is needed.
	end
endmodule
