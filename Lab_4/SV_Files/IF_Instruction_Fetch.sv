`timescale 1ns/10ps
`include "Flip_Flop_Structs.svh"
module IF_Instruction_Fetch (saved, Current, reset, clk);
	input logic reset, clk;
    input IF_Stage_Struct Current;
    output IF_Stage_Struct saved;

    // uses the D_FF module to save the instructions for the next module
    Flip_Flop_For_Loop #(32) flipflop_1 (saved.Instructions, Current.Instructions, reset, clk);
    Flip_Flop_For_Loop #(64) flipflop_2 (saved.PC, Current.PC, reset, clk);

endmodule