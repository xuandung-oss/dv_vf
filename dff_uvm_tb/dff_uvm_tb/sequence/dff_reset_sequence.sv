class dff_reset_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_reset_sequence);

	function new(string name = "dff_reset_sequence");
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

		repeat(3) begin
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 1;
			assert(tx.randomize() with {rst_n == 1;});
			finish_item(tx);	
		end

	endtask 

endclass 
