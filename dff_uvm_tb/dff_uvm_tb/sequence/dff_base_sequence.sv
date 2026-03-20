class dff_base_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_base_sequence)

	//Contructor 
	function new (string name = "dff_base_sequence");
		super.new(name);
	endfunction

	//Body 
	virtual task body();
		dff_transaction tx;
		
		//Generate 20 random transaction
		repeat(20) begin
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			assert(tx.randomize());
			finish_item(tx);
		end
	endtask 


endclass
