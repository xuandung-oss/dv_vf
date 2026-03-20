class dff_base_test extends uvm_test;
    `uvm_component_utils(dff_base_test)
    
    dff_env env;
    
    function new(string name = "dff_base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = dff_env::type_id::create("env", this);
    endfunction
    
    virtual task run_phase(uvm_phase phase);
        dff_base_sequence seq;
        
        phase.raise_objection(this);
        
        seq = dff_base_sequence::type_id::create("seq");
        seq.start(env.agent.sequencer);
        
        #100;
        phase.drop_objection(this);
    endtask
endclass

