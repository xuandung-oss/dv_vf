class dff_scoreboard extends uvm_scoreboard;
	`uvm_component_utils(dff_scoreboard)

	uvm_analysis_imp#(dff_transaction, dff_scoreboard) ap_imp;

	//Constructor
	function new (string name = "dff_scoreboard", uvm_component parent = null);
		super.new(name, parent);
	endfunction

	//Build Phase
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		ap_imp = new("ap_imp", this);
	endfunction

	
	int pass_count = 0;
	int fail_count = 0;

	
	//Write 
	virtual function void write(dff_transaction tx);
		bit expected_data;
		
		// At posedge clk, monitor samples the same d that DFF latches
		// (driven by driver at the PREVIOUS posedge via NBA).
		// So tx.q should equal tx.d (when not reset).
		if(!tx.rst_n)	
			expected_data = 0;
		else 
			expected_data = tx.d;
	
		//Compare 
		if(tx.q == expected_data) begin
				pass_count++;
				`uvm_info("SCOREBOARD", $sformatf("PASS: Expected=%0b, Got=%0b", expected_data, tx.q), UVM_MEDIUM)
		end else begin
				fail_count++;
				`uvm_info("SCOREBOARD", $sformatf("FAIL: Expected=%0b, Got=%0b", expected_data, tx.q), UVM_MEDIUM)
		end

	endfunction 
		
	virtual function void report_phase(uvm_phase phase);
		super.report_phase(phase);
		`uvm_info("SCOREBOARD", $sformatf("\n======\n Test Summary \n=======\n PASS: %0d\n FAIL: %0d\n =================", pass_count, fail_count), UVM_LOW)
	endfunction

endclass
