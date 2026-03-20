class dff_transaction extends uvm_sequence_item;
	//Signals
	rand bit d;
	rand bit rst_n;
	bit q;

	//UVM Factory Registration
	`uvm_object_utils_begin(dff_transaction)
		`uvm_field_int(d, UVM_ALL_ON)
		`uvm_field_int(rst_n, UVM_ALL_ON)
		`uvm_field_int(q, UVM_ALL_ON)
	`uvm_object_utils_end
	
	//Constraint
	constraint rst_n_cst {rst_n dist {0 := 1, 1 := 9};} //10% reset 

	//Constructor 
	function new(string name = "dff_transaction");
		super.new(name);
	endfunction

	//Convert to string for printing 
	virtual function string convert2str();
		return $sformatf("rst_n=%0b, d=%0b, q=%0b", rst_n, d, q);
	endfunction


endclass 
