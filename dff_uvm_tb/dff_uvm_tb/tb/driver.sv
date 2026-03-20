class dff_driver extends uvm_driver #(dff_transaction);

	//UVM Factory Registration
	`uvm_component_utils (dff_driver)

	virtual dff_if vif;

	//Contructor 
	function new (string name = "dff_driver", uvm_component parent = null);
		super.new(name, parent);
	endfunction

	
	virtual function void build_phase(uvm_phase phase);
		super.build_phase(phase);
			if(!uvm_config_db#(virtual dff_if)::get(this, "", "vif", vif))
				`uvm_fatal("NOVIF", "Virtual interface not found")
	endfunction

	virtual task run_phase(uvm_phase phase);
		dff_transaction tx;
		forever begin
			seq_item_port.get_next_item(tx);
			driver_transaction(tx);
			seq_item_port.item_done();
		end 
	endtask  

	virtual task driver_transaction(dff_transaction tx);
		@(posedge vif.clk);
		vif.d <= tx.d;
		vif.rst_n <= tx.rst_n;
		`uvm_info("DRIVER", $sformatf("Driving: %s", tx.convert2str()), UVM_HIGH)
	endtask 


endclass 
