class ahb_coverage extends uvm_subscriber#(ahb_sequence_item);
  `uvm_component_utils(ahb_coverage)
   virtual intf vif;
   ahb_sequence_item seq_item;
   int i;

  covergroup ahb_cov;
   option.per_instance = 1;
        cp_hwrite : coverpoint seq_item.hwrite {bins read  = {0};
    					bins write = {1};}

      /*cp_burst : coverpoint seq_item.hburst {bins incr  = {3'b001};//aaccording to my testcase
				       bins single = {3'b000};
				       bins incr16 = {3'b111};
  		    		       bins wrap16 = {3'b110};}*/
      /*cp_burst : coverpoint seq_item.hburst {bins incr  = {3'b001};//aaccording to my testcase
				       bins single = {3'b000};
				       bins incr8 = {3'b100};
  		    		       bins wrap8 = {3'b101};}*/
        cp_burst : coverpoint seq_item.hburst {bins incr  = {3'b001};//aaccording to my testcase
				       bins single = {3'b000};
				       bins incr4 = {3'b011};
  		    		       bins wrap4 = {3'b010};}

        cp_trans : coverpoint seq_item.htrans{ bins non_seq = {2'b00};
					       bins seq     = {2'b01};}

        cp_size : coverpoint seq_item.hsize {bins byte_s = {3'b000};//according to the testcases
					     bins h_word = {3'b001};
					     bins word = {3'b010};}

        cp_response : coverpoint seq_item.hresp{bins okay = {2'b00};
						bins err = {2'b01};}// this coverage will be 0% 

        cp_addr :coverpoint seq_item.haddr { bins low = {[32'h0000_0000 : 32'h0000_0fff]};
					     bins mid = {[32'h0000_1000 : 32'h0000_7fff]};
					     bins high = {[32'h0000_8000 : 32'h0000_ffff]};}

        cp_wdata:coverpoint seq_item.hwdata[i] iff (seq_item.hwrite == 1) {
						bins low_w = {[32'h0000_0001 : 32'h0000_ffff]};
  						bins high_w = {[32'hffff_0000 : 32'hffff_ffff]};}
        cp_rdata:coverpoint seq_item.hrdata[i] iff (seq_item.hwrite == 0) {
						bins range_r = {[32'h0000_0001 : 32'h0000_ffff]};					  	 bins high_r = {[32'hffff_0000 : 32'hffff_ffff]};}
        

  endgroup

  function new(string name = "ahb_coverage",uvm_component parent);
    super.new(name,parent);
    ahb_cov = new();
  endfunction

 function void write(ahb_sequence_item t);
     this.seq_item = t;
     ahb_cov.sample();
  endfunction
endclass

