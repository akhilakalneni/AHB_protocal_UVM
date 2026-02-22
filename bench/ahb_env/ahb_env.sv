class ahb_env extends uvm_env;
  `uvm_component_utils(ahb_env)

   ahb_agent ag;
   ahb_scoreboard scb;
   ahb_coverage cov;
   virtual intf vif;

 
  function new(string name = "ahb_env",uvm_component parent);
      super.new(name,parent);
  endfunction

 virtual function void build_phase(uvm_phase phase);
     super.build_phase(phase);

    if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
     `uvm_fatal("NOVIF_ENV","virtual interface not get in ENV")

    ag = ahb_agent::type_id::create("ag",this);
    scb = ahb_scoreboard::type_id::create("scb",this);
    cov = ahb_coverage::type_id::create("cov",this);

 endfunction

 virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
    ag.mon.ap_port.connect(scb.ap_imp);
    ag.mon.ap_port.connect(cov.analysis_export);
 endfunction
endclass

