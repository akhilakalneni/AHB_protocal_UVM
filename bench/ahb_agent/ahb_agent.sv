class ahb_agent extends uvm_agent;
 `uvm_component_utils(ahb_agent)
 
  ahb_sequencer seqr;
  ahb_driver drv;
  ahb_monitor mon;
  virtual intf vif;


 function new(string name = "ahb_agent",uvm_component parent);
    super.new(name,parent);
 endfunction

 virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
   `uvm_fatal("NOVIF_AGENT","virtual interface is not get in the AGENT")

  seqr = ahb_sequencer::type_id::create("seqr",this);
  drv = ahb_driver::type_id::create("drv",this);
  mon = ahb_monitor::type_id::create("mon",this);
 endfunction

 virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
   
   drv.seq_item_port.connect(seqr.seq_item_export);
 endfunction
endclass
