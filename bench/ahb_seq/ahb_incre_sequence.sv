class ahb_incre_sequence extends uvm_sequence#(ahb_sequence_item);
  `uvm_object_utils(ahb_incre_sequence)
   ahb_sequence_item seq_item;

 
  function new(string name ="ahb_incre_sequence");
    super.new(name);
  endfunction

  task body();
   int addr;
     //=====================SIZE:BYTE(1)=====================
   /* repeat(1)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 1;
        seq_item.hburst = 3'b011; // transfer : INCR4
       // seq_item.hburst = 3'b101; // transfer : INCR8
       // seq_item.hburst = 3'b111; // transfer : INCR16
        seq_item.hsize = 3'b000;  //BYTE
        finish_item(seq_item);

         start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 0;
      	seq_item.hburst = 3'b011; //transfer : INCR4
        //seq_item.hburst = 3'b101; // transfer : INCR8
        //seq_item.hburst = 3'b111; // transfer : INCR16
        seq_item.hsize = 3'b000; 
        finish_item(seq_item);

     end
*/
    //=====================SIZE:HALF_WORD(2)=====================
   repeat(1)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 1;
       seq_item.hburst = 3'b011; // transfer : INCR4
      //  seq_item.hburst = 3'b101; // transfer : INCR8
        //seq_item.hburst = 3'b111; // transfer : INCR16
        seq_item.hsize = 3'b001;  //HALF_WORD
        finish_item(seq_item);

        start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 0;
      	seq_item.hburst = 3'b011;   //transfer : INCR4
        //seq_item.hburst = 3'b101; // transfer : INCR8
        //seq_item.hburst = 3'b111; // transfer : INCR16
        seq_item.hsize = 3'b001; 
        finish_item(seq_item);
     end
     //==================SIZE:WORD(4)============================
    /*repeat(1)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 1;
       // seq_item.hburst = 3'b011; // transfer : INCR4
        //seq_item.hburst = 3'b101; // transfer : INCR8
        seq_item.hburst = 3'b111; // transfer : INCR16
        seq_item.hsize = 3'b010;  //WORD
        addr = seq_item.haddr;
        finish_item(seq_item);

         start_item(seq_item);
         
        assert(seq_item.randomize());
         seq_item.haddr = addr;
        seq_item.hwrite = 0;
        //seq_item.hburst = 3'b011; // transfer : INCR4
        //seq_item.hburst = 3'b101; // transfer : INCR8
        seq_item.hburst = 3'b111; // transfer : INCR16
	seq_item.hsize = 3'b010; 
        finish_item(seq_item);
     end*/

  endtask
endclass


