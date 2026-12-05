`ifndef FIVE_STAGE_CPU_STRUCT_SVH
`define FIVE_STAGE_CPU_STRUCT_SVH
// wires used inside each stage of Five_Stage_CPU

typedef struct packed {
	logic [31:0] Instructions;
	logic [63:0] PC;
	logic [63:0] next_PC;        // PC + 4
	logic Overflow_Null;
	logic Carry_Null;
	// picking the next PC (branches come back from RF)
	logic [63:0] PC_or_Target;
	logic [63:0] Choosen_PC;
} IF_Stage;

typedef struct packed {
    logic [31:0] Instructions;
    logic [63:0] PC;
    logic [63:0] Null;

    // Control logic values
    logic BL, RdtoReg, WrEn, RegWrite, RdtoPC, Flag_enable, Read_enable;
    logic [1:0] RegALU, memtoReg, to_PC;
    logic [2:0] ALU_OP;
    logic zero;

    // Mux to PC
    logic [63:0] to_PC_Result;

    // Adder 1 (branch target)
    logic Carry_Null_1;
    logic Overflow_Null_1;
    logic [63:0] Adder_out_1;
    logic Branch_Taken;

    // Adder 2
    logic Carry_Null_2;
    logic Overflow_Null_2;
    logic [63:0] Adder_out_2;

    // Register
    logic [4:0] Rd, Rn, Rm, Aa, Ab, Aw;
    logic [63:0] Da, Db;
    logic clk_n; // regfile writes on the falling edge

    // Forwarding
    logic [1:0] ForwardA, ForwardB;
    logic [63:0] Da_Forwarded, Db_Forwarded;

    // Intermediate values
    logic [11:0] Imm12;
    logic [63:0] Imm12_Zero_Extended;
    logic [8:0] Imm9;
    logic [63:0] Imm9_Sign_Extended;
    logic [25:0] Imm26;
    logic [27:0] Imm26_Shifted;
    logic [63:0] Sign_Extended_Imm26;
    logic [18:0] Imm19;
    logic [20:0] Imm19_Shifted;
    logic [63:0] Sign_Extended_Imm19;
} RF_Stage;

typedef struct packed {
    logic [31:0] Instructions;
    logic [63:0] PC;
    logic [63:0] Null;

    // Register values
    logic [63:0] Da;
    logic [63:0] Db;
    logic [4:0] Aw;

    // Intermediate values
    logic [63:0] Imm9_Sign_Extended;
    logic [63:0] Imm12_Zero_Extended;
    logic [63:0] Adder_out_2;

    // Control signals
    logic WrEn;
    logic RegWrite;
    logic Flag_enable;
    logic Read_enable;
    logic [1:0] RegALU;
    logic [1:0] memtoReg;
    logic [2:0] ALU_OP;

    // ALU results and flags
    logic [63:0] ALU_out;
    logic zero;
    logic negative;
    logic overflow;
    logic carry_out;
    logic new_overflow;
    logic old_overflow;
    logic new_negative;
    logic old_negative;
    logic new_zero;
    logic old_zero;
    logic new_carry_out;
    logic old_carry_out;

    // Mux to ALU
    logic [63:0] RegALU_Result;

    // value that gets forwarded back to RF (ALU_out, or PC + 4 for BL)
    logic [63:0] EX_result;
} EX_Stage;

typedef struct packed {
    logic [63:0] Db;
    logic [4:0] Aw;
    logic [63:0] ALU_out;
    logic WrEn;
    logic RegWrite;
    logic Read_enable;
    logic [1:0] memtoReg;
    logic [63:0] Adder_out_2;
    logic [63:0] read_data;
    logic [63:0] Null;

    // memtoReg mux output, forwarded back to RF and saved for WB
    logic [63:0] Dw;
} MEM_Stage;

`endif
