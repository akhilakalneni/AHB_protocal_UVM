class ahb_incre_test extends uvm_test;
 `uvm_component_utils(ahb_incre_test)
 
  ahb_env env;
  ahb_incre_sequence incre_seq;


 function new(string name="ahb_incre_test",uvm_component parent);
   super.new(name,parent);
 endfunction

 virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   
   env = ahb_env::type_id::create("env",this);
 endfunction

 task run_phase(uvm_phase phase);
`uvm_info("AHB_TEST", "STARTR:Running test ahb_test...", UVM_LOW);
  incre_seq = ahb_incre_sequence::type_id::create("incre_seq");

  phase.raise_objection(this);
   
  incre_seq.start(env.ag.seqr); 
  #500;
  phase.drop_objection(this);
`uvm_info("AHB_TEST", "END:Running test ahb_test...", UVM_LOW);


 endtask
endclass

