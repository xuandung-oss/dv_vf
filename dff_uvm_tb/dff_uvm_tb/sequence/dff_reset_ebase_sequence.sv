class dff_reset_ebase_sequence extends dff_base_sequence;
	`uvm_object_utils(dff_reset_ebase_sequence)

	function new(string name = "dff_reset_ebase_sequence");
		super.new(name);
	endfunction

	//Body 
	virtual task body();
		dff_transaction tx;
		
		tx = dff_transaction::type_id::create("tx");
		start_item(tx);
		tx.rst_n = 0;
		tx.d = 0;
		finish_item(tx);	
		
		//Run again stimulus from base_sequence 
		super.body();

	endtask 

endclass 
