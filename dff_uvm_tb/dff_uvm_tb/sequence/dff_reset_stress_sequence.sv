class dff_reset_stress_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_reset_stress_sequence)

	function new(string name = "dff_reset_stress_sequence");
		super.new(name);
	endfunction

	virtual task body();
		dff_transaction tx;

		// Rapid reset toggling with d=1
		repeat(10) begin
			// Assert reset
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 0;
			tx.d = 1;
			finish_item(tx);

			// Deassert reset, drive d=1
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 1;
			tx.d = 1;
			finish_item(tx);
		end
	endtask

endclass
