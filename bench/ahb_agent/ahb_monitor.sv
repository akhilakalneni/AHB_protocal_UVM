class ahb_monitor extends uvm_monitor;
  `uvm_component_utils(ahb_monitor)
   //ahb_sequence_item seq_item;
   virtual intf vif;
   uvm_analysis_port#(ahb_sequence_item)ap_port;
   int i;
  
     function new(string name = "ahb_monitor",uvm_component parent);
        super.new(name,parent);
        ap_port = new("ap_port",this);
     endfunction

     virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
        `uvm_fatal("NOVIF_MONITOR","virtual interface is not set in monitor")
     endfunction

     task addr_data(ahb_sequence_item seq_item);
        fork 
          collect_addr(seq_item);
          collect_data(seq_item);
        join
     endtask

     task collect_addr(ahb_sequence_item seq_item);
      @(vif.mon_cb)
      if(vif.mon_cb.hready )begin
      seq_item.haddr = vif.mon_cb.haddr;
      seq_item.hsel = vif.mon_cb.hsel;
      seq_item.hwrite = vif.mon_cb.hwrite;
      seq_item.hsize = vif.mon_cb.hsize;
      seq_item.hburst = vif.mon_cb.hburst;
      seq_item.htrans = vif.mon_cb.htrans;
      seq_item.hresp = vif.mon_cb.hresp;
      seq_item.hready = vif.mon_cb.hready;
      end
     endtask


     
     task collect_data(ahb_sequence_item seq_item);
       int burst_size;
        case(seq_item.hburst)
        3'b010 : burst_size = 4;
        3'b011 : burst_size = 4;
        3'b100 : burst_size = 8;
        3'b101 : burst_size = 8;
        3'b110 : burst_size = 16;
        3'b111 : burst_size = 16;
        3'b001 : burst_size = 5;//it is incr undefined lenth that why im taking random value 
        default burst_size = 1;
       endcase
        
       @(vif.mon_cb);
         if(vif.mon_cb.hready)begin
            if(seq_item.hwrite == 1)begin
              for(int i=0; i <= burst_size; i++)begin
               seq_item.hwdata[i] = vif.mon_cb.hwdata;
                 `uvm_info(get_type_name(),$sformatf("WRITE DATA_MONITOR : addr=%0d,data=%0d",seq_item.haddr,seq_item.hwdata[i]),UVM_LOW)
                end
            end 

            if(seq_item.hwrite == 0)begin
              for(int i=0; i <= burst_size; i++)begin
               seq_item.hrdata[i]= vif.mon_cb.hrdata;
                 `uvm_info(get_type_name(),$sformatf("READ DATA_MONITOR : addr=%0d,data=%0d",seq_item.haddr,seq_item.hrdata[i]),UVM_LOW)
              end
            end
         end
     endtask
 
     virtual task run_phase(uvm_phase phase);
       ahb_sequence_item seq_item;
    
        forever begin
          seq_item = ahb_sequence_item::type_id::create("seq_item");
          addr_data(seq_item);
          ap_port.write(seq_item);
         #1;
        end
     endtask
endclass







 

