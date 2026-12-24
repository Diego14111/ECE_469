`timescale 1ns/10ps
module decoder_4by16 (Out, Sel, Enable);
    output logic [15:0] Out;
    input logic [3:0] Sel;
    input logic Enable;
    logic NSel, Enable1, Enable2;

    not #0.05 NotSel (NSel, Sel[3]);

    and #0.05 e (Enable1, NSel, Enable);
    and #0.05 e1 (Enable2, Sel[3], Enable);

    decoder_3by8 D1 (Out[7:0], Sel[2:0], Enable1);
    decoder_3by8 D2 (Out[15:8], Sel[2:0], Enable2);

endmodule

module decoder_4by16_testbench;
    logic [15:0] Out;
    logic [3:0] Sel;
    logic Enable;

    decoder_4by16 dut (Out, Sel, Enable);   

    initial begin
    integer i;
	integer k;
	    for(k=0; k<2; k++) begin
		    for (i=0; i<16; i++) begin
                Sel = i; #1;
                Enable = k; #1;
		    end
	    end
    end
endmodule