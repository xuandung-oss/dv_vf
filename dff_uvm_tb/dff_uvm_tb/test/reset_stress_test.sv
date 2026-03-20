class dff_reset_stress_test extends dff_base_test;
	`uvm_component_utils(dff_reset_stress_test)

	function new(string name = "dff_reset_stress_test", uvm_component parent = null);
		super.new(name, parent);
	endfunction

	virtual task run_phase(uvm_phase phase);
		dff_reset_stress_sequence seq;

		phase.raise_objection(this);

		seq = dff_reset_stress_sequence::type_id::create("seq");
		seq.start(env.agent.sequencer);

		#100;
		phase.drop_objection(this);
	endtask

endclass
