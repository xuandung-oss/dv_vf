class dff_all_ones_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_all_ones_sequence)

	function new(string name = "dff_all_ones_sequence");
		super.new(name);
	endfunction

	virtual task body();
		dff_transaction tx;

		// First: deassert reset
		tx = dff_transaction::type_id::create("tx");
		start_item(tx);
		tx.rst_n = 1;
		tx.d = 1;
		finish_item(tx);

		// Drive d=1 for 20 cycles
		repeat(20) begin
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 1;
			tx.d = 1;
			finish_item(tx);
		end
	endtask

endclass
