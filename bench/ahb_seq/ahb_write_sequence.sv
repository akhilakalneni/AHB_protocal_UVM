class ahb_write_sequence extends uvm_sequence#(ahb_sequence_item);
  `uvm_object_utils(ahb_write_sequence)
   ahb_sequence_item seq_item;

 
  function new(string name ="ahb_write_sequence");
    super.new(name);
  endfunction

  task body();
   int i;
    repeat(1)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 1;
      	seq_item.haddr = 32'h7;
	seq_item.hburst = 3'b000; //single transfer 
	seq_item.hsize = 3'b000;  //size in byte
        finish_item(seq_item);

        /*  start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 0;
      	seq_item.haddr = 32'h7;
	seq_item.hburst = 3'b000; //single transfer 
	seq_item.hsize = 3'b000;  //size in byte
        finish_item(seq_item);
     */

    end
  endtask
endclass

