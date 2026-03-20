class dff_alternating_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_alternating_sequence)

	function new(string name = "dff_alternating_sequence");
		super.new(name);
	endfunction

	virtual task body();
		dff_transaction tx;
		bit toggle = 0;

		// Alternate d between 0 and 1 for 20 cycles
		repeat(20) begin
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 1;
			tx.d = toggle;
			finish_item(tx);
			toggle = ~toggle;
		end
	endtask

endclass
