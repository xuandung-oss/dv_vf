class dff_agent extends uvm_agent;
	`uvm_component_utils(dff_agent)

	virtual dff_if vif;
	dff_sequencer sequencer;
	dff_driver    driver;
	dff_monitor   monitor; 	


	//Constructor 
	function new (string name = "dff_agent", uvm_component parent = null);
		super.new(name, parent);
	endfunction

	//Build Phase 
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		monitor = dff_monitor::type_id::create("monitor", this);

		if(get_is_active() == UVM_ACTIVE) begin
			sequencer = dff_sequencer::type_id::create("sequencer", this);	
			driver  = dff_driver::type_id::create("driver", this);	
		end
	endfunction

	//Connect Phase 
	virtual function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		if(get_is_active() == UVM_ACTIVE) begin
			driver.seq_item_port.connect(sequencer.seq_item_export);
		end

	endfunction
	

endclass 
