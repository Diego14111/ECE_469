`timescale 1ns/10ps
module decoder_5by32 (Out, Sel, Enable);
    output logic [31:0] Out;
    input logic [4:0] Sel;
    input logic Enable;
    logic NSel, Enable1, Enable2;

    not #0.05 NotSel (NSel, Sel[4]);

    and #0.05 e (Enable1, NSel, Enable);
    and #0.05 e1 (Enable2, Sel[4], Enable);

    decoder_4by16 D1 (Out[15:0], Sel[3:0], Enable1);
    decoder_4by16 D2 (Out[31:16], Sel[3:0], Enable2);

endmodule

module decoder_5by32_testbench;
    logic [31:0] Out;
    logic [4:0] Sel;
    logic Enable;

    decoder_5by32 dut (Out, Sel, Enable);   

    initial begin
    integer i;
	integer k;
	    for(k=0; k<2; k++) begin
		    for (i=0; i<32; i++) begin
                Sel = i; #1;
                Enable = k; #1;
		    end
	    end
    end
endmodule