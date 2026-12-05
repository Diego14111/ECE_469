`timescale 1ns/10ps
`include "Flip_Flop_Structs.svh"

module EX_Execute (saved, Current, reset, clk);

    input logic reset, clk;
    input EX_Stage_Struct Current;
    output EX_Stage_Struct saved;

    // Regfile registers
    Flip_Flop_For_Loop #(64) flipflop_3 (saved.Db, Current.Db, reset, clk);
    Flip_Flop_For_Loop #(5) flipflop_4 (saved.Aw, Current.Aw, reset, clk);

    // Control signals
    Flip_Flop_For_Loop #(1) flipflop_13 (saved.WrEn, Current.WrEn, reset, clk);
    Flip_Flop_For_Loop #(1) flipflop_14 (saved.RegWrite, Current.RegWrite, reset, clk);
    Flip_Flop_For_Loop #(1) flipflop_19 (saved.Read_enable, Current.Read_enable, reset, clk);
    Flip_Flop_For_Loop #(2) flipflop_12 (saved.memtoReg, Current.memtoReg, reset, clk);

    // ALU and Adder outputs
    Flip_Flop_For_Loop #(64) flipflop_20 (saved.ALU_out, Current.ALU_out, reset, clk);
    Flip_Flop_For_Loop #(64) flipflop_22 (saved.Adder_out_2, Current.Adder_out_2, reset, clk);

endmodule