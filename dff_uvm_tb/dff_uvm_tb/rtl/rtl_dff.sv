//UVM Build Order: Interface → Transaction → Driver/Monitor → Agent → Env → Sequence → Test



module dff_rtl (
	input logic d,
	input logic rst_n, clk, 
	output logic q
);

always @ (posedge clk or negedge rst_n) begin
	if (!rst_n) 
		q <= 1'h0;
	else 
		q <= d;

end 

endmodule 
