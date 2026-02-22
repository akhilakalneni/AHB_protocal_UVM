class ahb_sequence_item extends uvm_sequence_item;
  `uvm_object_utils(ahb_sequence_item)

  rand bit[31:0]haddr;
  rand bit[31:0]hwdata[16];
  rand bit[2:0]hsize;
  rand bit[2:0]hburst;
  bit hsel;
  rand bit hwrite;
  rand bit[1:0]htrans;

   bit [1:0]hresp;
  bit hready;
  bit[31:0]hrdata[16];
 function new(string name ="ahb_sequence_item");
     super.new(name);
  endfunction
 

  
  constraint aligned_addr_range{
	if(hsize == 3'b001) haddr%2 == 0;//                               
	if(hsize == 3'b010) haddr%4 == 0;
	if(hsize == 3'b011) haddr%8 == 0;
	if(hsize == 3'b100) haddr%16 == 0;
	if(hsize == 3'b101) haddr%32 == 0;
	if(hsize == 3'b110) haddr%64 == 0;
	if(hsize == 3'b111) haddr%128 == 0;
        haddr inside {[0:100]};}

//aligned size
 constraint aligned_size_range_write{
  foreach(hwdata[i])
    if(hsize == 3'b000)
      hwdata[i] >> 8 == 24'h00_0000;
    else if(hsize == 3'b001)
      hwdata[i] >> 16 == 16'h0000;}


 constraint aligned_size_range_read{
  foreach(hrdata[i])
    if(hsize == 3'b000)
      hrdata[i] >> 8 == 24'h00_0000;
    else if(hsize == 3'b001)
      hrdata[i] >> 16 == 16'h0000;}

endclass
