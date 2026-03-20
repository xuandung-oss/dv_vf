module dff_tb_top();
	import uvm_pkg::*;
	`include "uvm_macros.svh"
	import dff_tb_pkg::*;
	import dff_seq_pkg::*;
	import dff_test_pkg::*;

	//Clock generation
	bit clk;
	initial begin
		clk = 0;
		forever #5 clk = ~clk;
	end

	//Interface instantiation 
	dff_if vif(clk);

	//DUT instantiation
	dff_rtl my_dut(.clk(vif.clk), 
								 .rst_n(vif.rst_n),
								 .d(vif.d),
								 .q(vif.q));

	//Pass interface to DUT
	initial begin
		uvm_config_db#(virtual dff_if)::set(null, "*", "vif", vif);

		//Run test
		run_test();
	end
	
	//Timeout watchdog 
	initial begin
		#10000;
		$display("ERROR: Timeout!");
		$finish();
	end


endmodule 
