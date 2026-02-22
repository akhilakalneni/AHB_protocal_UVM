class ahb_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(ahb_scoreboard)
   ahb_sequence_item seq_exp[$];
   int i;
 
     uvm_analysis_imp#(ahb_sequence_item,ahb_scoreboard)ap_imp;

     bit[31:0] mem [255:0];

     function new(string name="ahb_scoreboard",uvm_component parent);
       super.new(name,parent);
       ap_imp = new("ap_imp",this);
     endfunction

     function void write(ahb_sequence_item seq_item);
       seq_exp.push_back(seq_item);
     endfunction

     task run_phase(uvm_phase phase);
         ahb_sequence_item seq_item;
      forever begin
         // wait until something is in the queue
           wait(seq_exp.size() > 0)begin
           seq_item = seq_exp.pop_front();
          `uvm_info(get_type_name(),$sformatf("CHECKING QUEUE : addr=%0h,data=%0h",seq_item. haddr,seq_item.hwdata[i]),UVM_LOW)
      end

      if (seq_item == null) begin
        `uvm_fatal("SCOREBOARD", "Received NULL seq_item")
      end

       if(seq_item.hwrite)
          begin//=====WRITE DATA==========================
          mem[seq_item.haddr] = seq_item.hwdata[i];
           `uvm_info("SCOREBOARD",$sformatf("WRITE PASS : addr=%0h,data=%0h",seq_item.haddr, seq_item.hwdata[i]),UVM_LOW)
          end
       else 
          begin//========READ DATA=========COMPARISSION===
           if(mem[seq_item.haddr] === seq_item.hrdata[i])
             `uvm_info("SCOREBOARD",$sformatf("READ PASS : addr=%0h,actual_data=%0h,expected= %0h",seq_item.haddr,seq_item.hrdata[i],mem[seq_item.haddr]),UVM_LOW)
        
           else
              `uvm_info("SCOREBOARD",$sformatf("READ FAILED : addr=%0h,actual_data=%0h,expected=%0h",seq_item.haddr,seq_item.hrdata[i],mem[seq_item.haddr]),UVM_LOW)
          end

     end
   endtask
endclass

