parameter int WIDTH = 64;

//Mux pack Currently Supports up to a 32by1 mux
typedef struct packed {
    //Result
    logic [WIDTH-1:0] Result;

    //Select
    logic [4:0] Sel;

    //Inputs
    logic [WIDTH-1:0] D0, D1, D2, D3, D4, D5, D6, D7;
    logic [WIDTH-1:0] D8, D9, D10, D11, D12, D13, D14, D15;
    logic [WIDTH-1:0] D16, D17, D18, D19, D20, D21, D22, D23;
    logic [WIDTH-1:0] D24, D25, D26, D27, D28, D29, D30, D31;

    //Enable
    logic Enable;

    //Internal
    logic [WIDTH-1:0] y1, y2;
	logic [WIDTH-1:0] Temp_Result;
    logic Not_Sel;

} mux_pack;