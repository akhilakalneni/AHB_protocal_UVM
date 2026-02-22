class ahb_wrap_test extends uvm_test;
 `uvm_component_utils(ahb_wrap_test)
 
  ahb_env env;
  ahb_wrap_sequence wrap_seq;


 function new(string name="ahb_wrap_test",uvm_component parent);
   super.new(name,parent);
 endfunction

 virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   
   env = ahb_env::type_id::create("env",this);
 endfunction

 task run_phase(uvm_phase phase);
`uvm_info("AHB_TEST", "STARTR:Running test ahb_test...", UVM_LOW);
  wrap_seq = ahb_wrap_sequence::type_id::create("wrap_seq");

  phase.raise_objection(this);
   
  wrap_seq.start(env.ag.seqr); 
  #300;
  phase.drop_objection(this);
`uvm_info("AHB_TEST", "END:Running test ahb_test...", UVM_LOW);


 endtask
endclass

