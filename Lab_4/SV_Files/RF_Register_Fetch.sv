`timescale 1ns/10ps
`include "Flip_Flop_Structs.svh"

module RF_Register_Fetch (saved, Current, reset, clk);

    input logic reset, clk;
    input RF_Stage_Struct Current;
    output RF_Stage_Struct saved;

    // PC and Instructions
    Flip_Flop_For_Loop #(64) flipflop_1 (saved.PC, Current.PC, reset, clk);
    Flip_Flop_For_Loop #(32) flipflop_110 (saved.Instructions, Current.Instructions, reset, clk);

    // Regfile registers (already forwarded)
    Flip_Flop_For_Loop #(64) flipflop_2 (saved.Da, Current.Da, reset, clk);
    Flip_Flop_For_Loop #(64) flipflop_3 (saved.Db, Current.Db, reset, clk);
    Flip_Flop_For_Loop #(5) flipflop_4 (saved.Aw, Current.Aw, reset, clk);

    // Intermediate values
    Flip_Flop_For_Loop #(64) flipflop_5 (saved.Imm12_Zero_Extended, Current.Imm12_Zero_Extended, reset, clk);
    Flip_Flop_For_Loop #(64) flipflop_6 (saved.Imm9_Sign_Extended, Current.Imm9_Sign_Extended, reset, clk);
    Flip_Flop_For_Loop #(64) flipflop_20 (saved.Adder_out_2, Current.Adder_out_2, reset, clk);

    // Control signals
    Flip_Flop_For_Loop #(1) flipflop_11 (saved.WrEn, Current.WrEn, reset, clk);
    Flip_Flop_For_Loop #(1) flipflop_12 (saved.RegWrite, Current.RegWrite, reset, clk);
    Flip_Flop_For_Loop #(1) flipflop_14 (saved.Flag_enable, Current.Flag_enable, reset, clk);
    Flip_Flop_For_Loop #(1) flipflop_15 (saved.Read_enable, Current.Read_enable, reset, clk);
    Flip_Flop_For_Loop #(2) flipflop_16 (saved.RegALU, Current.RegALU, reset, clk);
    Flip_Flop_For_Loop #(2) flipflop_17 (saved.memtoReg, Current.memtoReg, reset, clk);
    Flip_Flop_For_Loop #(3) flipflop_19 (saved.ALU_OP, Current.ALU_OP, reset, clk);

endmodule
