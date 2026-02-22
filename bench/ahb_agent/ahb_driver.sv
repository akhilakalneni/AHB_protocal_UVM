class ahb_driver extends uvm_driver#(ahb_sequence_item);
  `uvm_component_utils(ahb_driver)
   ahb_sequence_item seq_item;
   virtual intf vif;
   

   function new(string name = "ahb_driver",uvm_component parent);
      super.new(name,parent);
   endfunction
   
   virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
    if(!uvm_config_db#(virtual intf)::get(this,"","vif",vif))
     `uvm_fatal("NOVIF_DRIVER","virtual interface handle is not get in driver")
   endfunction


   task run_phase(uvm_phase phase);
       rst();
      forever begin
       seq_item = ahb_sequence_item::type_id::create("seq_item");
        
       seq_item_port.get_next_item(seq_item);
        drive(seq_item);
       seq_item_port.item_done();
      end
   endtask

    task drive(ahb_sequence_item seq_item);
        fork
          drv_addr(seq_item);
          //without this delay the drv and addr phase is getting in same clock cycle
	  @(vif.drv_cb)//there is no ; here becouse fork_join will treate this as thread only
      	  drv_data(seq_item);
	 
        join
    endtask
   task rst();
     @(vif.drv_cb);
      vif.drv_cb.haddr <= 0;
      vif.drv_cb.hsel <= 0;
      vif.drv_cb.hwrite<= 0;
      vif.drv_cb.hsize <= 0;
      vif.drv_cb.hburst <= 0;
      vif.drv_cb.htrans <= 0;
      vif.drv_cb.hwdata <= 0;
	`uvm_info("DRV","INSIDE RESET TASK",UVM_NONE)
   endtask
  

 function int size_of_transfer(ahb_sequence_item seq_item);
   if(seq_item.hsize == 3'b000) return(1); 
   if(seq_item.hsize == 3'b001) return(2); 
   if(seq_item.hsize == 3'b010) return(4); 
   if(seq_item.hsize == 3'b011) return(8); 
   if(seq_item.hsize == 3'b100) return(16); 
   if(seq_item.hsize == 3'b101) return(32); 
   if(seq_item.hsize == 3'b110) return(64); 
   if(seq_item.hsize == 3'b111) return(128); 
 endfunction

   task drv_addr(ahb_sequence_item seq_item);
      @(vif.drv_cb);
      vif.drv_cb.haddr <= seq_item.haddr;
      vif.drv_cb.hsel <= 1;
      vif.drv_cb.hwrite <= seq_item.hwrite;
      vif.drv_cb.hsize <= seq_item.hsize;
      vif.drv_cb.hburst <= seq_item.hburst;
      //vif.drv_cb.hwdata <= seq_item.hwdata[i];
      vif.drv_cb.htrans <= 2'b00;//im making my first transfer as NON_SEQ
      //vif.drv_cb.htrans <= seq_item.htrans; 
      @(vif.drv_cb);
      next_addr_logic(seq_item);
  endtask

   task next_addr_logic(ahb_sequence_item seq_item);
       bit[31:0] address;
       bit[31:0] lower_boundary,upper_boundary;
       int addr_boundary_burst;
       int burst_size;//when im takng bit it is not wraping so i replace it with int 
       
       address = seq_item.haddr;//the 1st addr is NONSEQ.
       
        //for burst values        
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
     
         addr_boundary_burst = size_of_transfer(seq_item) * burst_size;
        $display("burst_size =%0d,addr_boundary_burst = %0d",burst_size,addr_boundary_burst);
        lower_boundary = (address/addr_boundary_burst)*addr_boundary_burst;


      for(int i=0; i <= burst_size; i++)begin
          vif.drv_cb.haddr <= address;

        if(i==0)begin
          vif.drv_cb.htrans <= seq_item.htrans;//u can take seq_item.htrans in placeof value 
        end else begin
         @(vif.drv_cb)
          vif.drv_cb.htrans <= 2'b01;
        end


       //@(vif.drv_cb)//if i use this here the htrans staying 2 clock cycles in non seq
        

        if(seq_item.hburst inside {3'b000,3'b001,3'b011,3'b101,3'b111})begin
          address = address + size_of_transfer(seq_item);
          $display("hburst = %0d,address = %0d",seq_item.hburst,address);
        end else begin
              if(seq_item.hburst inside {3'b010,3'b100,3'b110})
                address = address + size_of_transfer(seq_item);
                if(address >= lower_boundary + addr_boundary_burst)begin 
 	          address = lower_boundary;
                  $display("hburst = %0d,address = %0d",seq_item.hburst,address);
                end
              end
 
       end
   endtask
  
  task drv_data(ahb_sequence_item seq_item);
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
     if(seq_item.hwrite == 1'b1)
     for(int i=0; i <= burst_size; i++)begin
        @(vif.drv_cb)//without this the data and address phase is getting in same clk cycle
     `uvm_info("INSIDE DATA DRIVE",$sformatf("HWRITE:%0d",seq_item.hwrite),UVM_NONE)
        vif.drv_cb.hwdata <= seq_item.hwdata[i];
     end 
      
     if(seq_item.hwrite == 0)begin
      foreach(seq_item.hwdata[i])
       vif.drv_cb.hwdata[i]<=0;
     end
      
  endtask
endclass

 





