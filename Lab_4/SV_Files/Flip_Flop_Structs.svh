`ifndef FLIP_FLOP_STRUCTS_SVH
`define FLIP_FLOP_STRUCTS_SVH
// values that get saved in the pipeline registers between each stage

// IF -> RF
typedef struct packed {

    logic [31:0] Instructions;
    logic [63:0] PC;

} IF_Stage_Struct;

// RF -> EX
typedef struct packed {
    logic [31:0] Instructions;
    logic [63:0] PC;

    // Da and Db are the forwarded values, not the raw regfile outputs
    logic [63:0] Da;
    logic [63:0] Db;
    logic [4:0] Aw;

    logic [63:0] Imm9_Sign_Extended;
    logic [63:0] Imm12_Zero_Extended;
    logic [63:0] Adder_out_2; // PC + 4 for BL

    logic WrEn;
    logic RegWrite;
    logic Flag_enable;
    logic Read_enable;
    logic [1:0] RegALU;

    logic [1:0] memtoReg;
    logic [2:0] ALU_OP;

} RF_Stage_Struct;

// EX -> MEM
typedef struct packed {
    logic [4:0] Aw;
    logic [63:0] Db;

    logic [1:0] memtoReg;
    logic WrEn;
    logic RegWrite;
    logic Read_enable;

    // Outputs
    logic [63:0] ALU_out;
    logic [63:0] Adder_out_2;

} EX_Stage_Struct;

// MEM -> WB (Dw is already picked by the memtoReg mux in MEM)
typedef struct packed {
    logic [63:0] Dw;
    logic [4:0] Aw;
    logic RegWrite;

} MEM_Stage_Struct;

`endif
