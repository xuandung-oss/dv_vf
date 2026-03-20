class dff_monitor extends uvm_monitor;
	//UVM factory Registration	
	`uvm_component_utils(dff_monitor)
	
	virtual dff_if vif;
	uvm_analysis_port #(dff_transaction) ap;

	//Constructor
	function new (string name = "dff_monitor", uvm_component  parent = null);
		super.new(name, parent);


	endfunction

	//Build Phase 
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);	
		ap = new("ap", this);
		if(!uvm_config_db#(virtual dff_if)::get(this, "", "vif", vif))
			`uvm_fatal("NOVIF", "Virtual interface not found")
	endfunction

	//Run Phase
	virtual task run_phase(uvm_phase phase);
		dff_transaction tx;
		
		forever begin
				@(posedge vif.clk);
				tx = dff_transaction::type_id::create("tx");
				tx.rst_n = vif.rst_n;
				tx.d = vif.d;

				@(negedge vif.clk);
				tx.q = vif.q;
			
				`uvm_info("MONITOR", $sformatf("Monitored: %s", tx.convert2str()), UVM_HIGH)
				//Send to scoreboard 
				ap.write(tx);
		end 
		
	endtask

endclass 
