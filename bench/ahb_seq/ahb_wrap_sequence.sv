
class ahb_wrap_sequence extends uvm_sequence#(ahb_sequence_item);
  `uvm_object_utils(ahb_wrap_sequence)
   ahb_sequence_item seq_item;

 
  function new(string name ="ahb_wrap_sequence");
  super.new(name);
  endfunction

  task body();
        //=====================SIZE:BYTE(1)=====================
   repeat(1)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 1;
        seq_item.hburst = 3'b010; // transfer : WRAP4
       // seq_item.hburst = 3'b100; // transfer : WRAP8
       // seq_item.hburst = 3'b110; // transfer : WRAP16
        seq_item.hsize = 3'b000;  //BYTE
        finish_item(seq_item);

         start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.hwrite = 0;
      	 seq_item.hburst = 3'b010; // transfer : WRAP4
       // seq_item.hburst = 3'b100; // transfer : WRAP8
       // seq_item.hburst = 3'b110; // transfer : WRAP16
        seq_item.hsize = 3'b000; 
        finish_item(seq_item);

     end

    //=====================SIZE:HALF_WORD(2)=====================
   /* repeat(1)begin
     int addr;
      seq_item = ahb_sequence_item::type_id::create("seq_item");
           start_item(seq_item);
        assert(seq_item.randomize());
        
        seq_item.hwrite = 1;
        seq_item.hburst = 3'b010; // transfer : WRAP4
        //seq_item.hburst = 3'b100; // transfer : WRAP8
       // seq_item.hburst = 3'b110; // transfer : WRAP16
        seq_item.hsize = 3'b010;  //HALF_WORD

        addr = seq_item.haddr;
        finish_item(seq_item);

         start_item(seq_item);
        assert(seq_item.randomize());
        seq_item.haddr =addr;
        seq_item.hwrite = 0;
      	 seq_item.hburst = 3'b010; // transfer : WRAP4
       // seq_item.hburst = 3'b100; // transfer : WRAP8
       // seq_item.hburst = 3'b110; // transfer : WRAP16
        seq_item.hsize = 3'b001; 
        finish_item(seq_item);
     end*/
    
     //==================SIZE:WORD(4)============================
    /*repeat(1)begin
      int addr;
    seq_item = ahb_sequence_item::type_id::create("seq_item");


             begin
    
           start_item(seq_item);

        assert(seq_item.randomize() with {
        seq_item.hwrite == 1'b1;
       //  seq_item.hburst == 3'b010; // transfer : WRAP4
       // seq_item.hburst == 3'b100; // transfer : WRAP8
       seq_item.hburst == 3'b110; // transfer : WRAP16
        seq_item.hsize == 3'b010;});  //WORD
        addr = seq_item.haddr; 
 
      finish_item(seq_item);
     end
    begin
  

      start_item(seq_item);

        assert(seq_item.randomize() with {
        seq_item.haddr == addr;
        seq_item.hwrite == 1'b0;
      // seq_item.hburst == 3'b010; // transfer : WRAP4
       // seq_item.hburst == 3'b100; // transfer : WRAP8
        seq_item.hburst == 3'b110; // transfer : WRAP16
	seq_item.hsize == 3'b010;});

        finish_item(seq_item);
     end
  end*/
 endtask
endclass


