`include "uvm_macros.svh"
import uvm_pkg::*;
import ahb_pkg::*;


module top;
 bit clk;
 bit hresetn;

 intf vif(clk,hresetn);

 ahb_slave dut(.clk(clk),
		.hresetn(vif.hresetn),
		.hsel(vif.hsel),
		.hwdata(vif.hwdata),
		.haddr(vif.haddr),
		.hsize(vif.hsize),
		.hburst(vif.hburst),
		.htrans(vif.htrans),
		.hwrite(vif.hwrite),
		.hrdata(vif.hrdata),
		.hready(vif.hready),
		.hresp(vif.hresp));

initial clk = 0;
always #10 clk = ~clk;


initial begin
hresetn = 0;
#20;
hresetn =1;
end

initial begin
  uvm_config_db#(virtual intf)::set(null,"*","vif",vif);
 run_test("");
end


initial begin
  $dumpfile("dump.vcd");
  $dumpvars;
  #1000;
  $finish();
end
endmodule

