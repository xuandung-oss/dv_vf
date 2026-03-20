class dff_reset_test extends dff_base_test;
	`uvm_component_utils(dff_reset_test)

	function new (string name = "dff_reset_test", uvm_component parent = null);
		super.new(name, parent);
	endfunction
	
	//Run Phase
	virtual task run_phase(uvm_phase phase);
		dff_reset_sequence seq_reset;
		
		phase.raise_objection(this);

		seq_reset = dff_reset_sequence::type_id::create("seq_reset");
		seq_reset.start(env.agent.sequencer);

		#100;
		phase.drop_objection(this);
	endtask

endclass 
