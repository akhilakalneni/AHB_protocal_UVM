class ahb_sequence extends uvm_sequence#(ahb_sequence_item);
  `uvm_object_utils(ahb_sequence)
   ahb_sequence_item seq_item;

 
  function new(string name ="ahb_sequence");
    super.new(name);
  endfunction

  task body();
   int i;
    repeat(2)begin
      seq_item = ahb_sequence_item::type_id::create("seq_item");
       start_item(seq_item);
       assert(seq_item.randomize());
       finish_item(seq_item);
    end
  endtask
 endclass

