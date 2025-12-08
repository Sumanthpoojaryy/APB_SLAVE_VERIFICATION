// Code your testbench here
// or browse Examples
`include "uvm_macros.svh"
`include "apb_pkg.sv"
`include "apb_slv_interface.sv"
//`include "apb_slv_bind.sv"
//`include "apb_slv_assertion.sv"
`include "design.v"
module top;
  bit PCLK;
  logic PRESETn;
  always #5 PCLK = ~PCLK;
  event active_monitor_trigger, passive_monitor_trigger;
  
  import apb_pkg::*;
  import uvm_pkg::*;
  
  initial begin
    PRESETn = 1'b0;
    #45 PRESETn = 1'b1;
  end
  
  apb_slv_interface intf(PCLK,PRESETn);
  
  apb_slave #(`ADDR_WIDTH,`DATA_WIDTH,`MEM_DEPTH)dut (.PRESETn(PRESETn),.PCLK(PCLK),.PADDR(intf.PADDR),.PSEL(intf.PSEL),.PENABLE(intf.PENABLE),.PWRITE(intf.PWRITE),.PWDATA(intf.PWDATA),.PSTRB(intf.PSTRB),.PREADY(intf.PREADY),.PSLVERR(intf.PSLVERR),.PRDATA(intf.PRDATA));
  
  initial begin
    uvm_config_db#(virtual apb_slv_interface)::set(uvm_root::get(),"*","vif",intf);

    
    uvm_config_db#(event)::set(uvm_root::get(),"*","active_monitor_trigger",active_monitor_trigger);
    uvm_config_db#(event)::set(uvm_root::get(),"*","passive_monitor_trigger",passive_monitor_trigger);
    
    $dumpfile("dump.vcd");
    $dumpvars;
  end
  initial begin
    run_test("apb_regression");
    #100 $finish;
  end
endmodule
