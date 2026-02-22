interface intf(input bit clk,input bit hresetn);
  logic hsel;
  logic hwrite;
  logic [31:0]haddr;
  logic [31:0]hwdata;
  logic [2:0]hsize;
  logic [2:0]hburst;
  logic [1:0]htrans;

  logic [31:0]hrdata;
  logic hready;
  logic [1:0]hresp;

 clocking drv_cb @(posedge clk);
   default input #0 output #1;
   output hsel,hwrite,haddr,hwdata,hsize,hburst,htrans;
   input  hrdata,hready,hresp;
 endclocking

 clocking mon_cb @(posedge clk);
    default input #0 output #1;
   input hsel,hwrite,haddr,hwdata,hsize,hburst,htrans;
   input hrdata,hready,hresp;
 endclocking
 
 /*modport tb(output hsel,hwrite,haddr,hwdata,hsize,hburst,htrans,input hrdata,hready,hresp);
 modport rtl(input hsel,hwrite,haddr,hwdata,hsize,hburst,htrans,output hrdata,hready,hresp);*/

//===============transfer_states==================
property transfer;
 @(posedge clk)
 hsel |-> (htrans inside {2'b00, 2'b01});
endproperty

assert property (transfer)
  $display("TRANSFER : assertion PASSED");
else
  $display("TRANSFER : assertion FAILED");


property no_transfer;
 @(posedge clk)
 (htrans inside {2'b10, 2'b11}) |-> !hsel;
endproperty

assert property (transfer)
  $display("NO_TRANSFER : assertion PASSED");
else
  $display("NO_TRANSFER : assertion FAILED");


property seq_non_seq;
 @(posedge clk)
 (htrans == 2'b01) |-> $past(htrans) inside {2'b01,2'b00};
endproperty

assert property (seq_non_seq)
  $display("SEQ_NON_SEQ : assertion PASSED");
else
  $display("SEQ_NON_SEQ : assertion FAILED");


//=================data_addr=================
property addr_data;
 @(posedge clk)
 haddr |-> ##1 hwdata;
endproperty

assert property (addr_data)
  $display("DATA_ADDR : assertion PASSED");
else
  $display("DATA_ADDR : assertion FAILED");

//=================response==================
property respons;
 @(posedge clk)
  hresp inside {2'b00,2'b01};
endproperty 

assert property (respons)
  $display("RESPONSE : assertion PASSED");
else
  $display("RESPONSE : assertion FAILED");

endinterface

   
