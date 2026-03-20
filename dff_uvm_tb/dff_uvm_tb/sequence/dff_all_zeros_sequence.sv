class dff_all_zeros_sequence extends uvm_sequence #(dff_transaction);
	`uvm_object_utils(dff_all_zeros_sequence)

	function new(string name = "dff_all_zeros_sequence");
		super.new(name);
	endfunction

	virtual task body();
		dff_transaction tx;

		// Drive d=0 for 20 cycles (no reset)
		repeat(20) begin
			tx = dff_transaction::type_id::create("tx");
			start_item(tx);
			tx.rst_n = 1;
			tx.d = 0;
			finish_item(tx);
		end
	endtask

endclass
