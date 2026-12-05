`timescale 1ns/10ps
`include "Flip_Flop_Structs.svh"
module MEM_Register_Fetch (saved, Current, reset, clk);
    input logic reset, clk;
    input MEM_Stage_Struct Current;
    output MEM_Stage_Struct saved;

    // value going back into the regfile (picked by the memtoReg mux in MEM)
    Flip_Flop_For_Loop #(64) flipflop_20 (saved.Dw, Current.Dw, reset, clk);

    // Regfile registers
    Flip_Flop_For_Loop #(5) flipflop_4 (saved.Aw, Current.Aw, reset, clk);

    // Control signals
    Flip_Flop_For_Loop #(1) flipflop_14 (saved.RegWrite, Current.RegWrite, reset, clk);

endmodule
