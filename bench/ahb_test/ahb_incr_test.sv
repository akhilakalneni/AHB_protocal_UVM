class ahb_incr_test extends uvm_test;
 `uvm_component_utils(ahb_incr_test)
 
  ahb_env env;
  ahb_incr_sequence incr_seq;


 function new(string name="ahb_incr_test",uvm_component parent);
   super.new(name,parent);
 endfunction

 virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   
   env = ahb_env::type_id::create("env",this);
 endfunction

 task run_phase(uvm_phase phase);
`uvm_info("AHB_TEST", "STARTR:Running test ahb_test...", UVM_LOW);
  incr_seq = ahb_incr_sequence::type_id::create("incr_seq");

  phase.raise_objection(this);
   
  incr_seq.start(env.ag.seqr); 
  #300;
  phase.drop_objection(this);
`uvm_info("AHB_TEST", "END:Running test ahb_test...", UVM_LOW);


 endtask
endclass

