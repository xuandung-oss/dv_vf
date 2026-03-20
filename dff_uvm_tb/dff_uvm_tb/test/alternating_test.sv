class dff_alternating_test extends dff_base_test;
	`uvm_component_utils(dff_alternating_test)

	function new(string name = "dff_alternating_test", uvm_component parent = null);
		super.new(name, parent);
	endfunction

	virtual task run_phase(uvm_phase phase);
		dff_alternating_sequence seq;

		phase.raise_objection(this);

		seq = dff_alternating_sequence::type_id::create("seq");
		seq.start(env.agent.sequencer);

		#100;
		phase.drop_objection(this);
	endtask

endclass
