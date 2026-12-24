`timescale 1ns/10ps
module decoder_3by8 (Out, Sel, Enable);
    output logic [7:0] Out;
    input logic [2:0] Sel;
    input logic Enable;
    logic NSel, Enable1, Enable2;

    not #0.05 NotSel (NSel, Sel[2]);

    and #0.05 e (Enable1, NSel, Enable);
    and #0.05 e1 (Enable2, Sel[2], Enable);

    decoder_2by4 D1 (Out[3:0], Sel[1:0], Enable1);
    decoder_2by4 D2 (Out[7:4], Sel[1:0], Enable2);

endmodule

module decoder_3by8_testbench;
    logic [7:0] Out;
    logic [2:0] Sel;
    logic Enable;

    decoder_3by8 dut (Out, Sel, Enable);   

    initial begin
    integer i;
	integer k;
	    for(k=0; k<2; k++) begin
		    for (i=0; i<8; i++) begin
                Sel = i; #1;
                Enable = k; #1;
		    end
	    end
    end
endmodule