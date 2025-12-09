interface apb_slv_interface(input bit PCLK, PRESETn);
  logic [`DATA_WIDTH-1:0]PRDATA;
	logic PREADY;
	logic PSLVERR;

	logic PSEL;
	logic PENABLE;
	logic PWRITE;
	logic [`ADDR_WIDTH-1:0] PADDR;
	logic [`DATA_WIDTH-1:0] PWDATA;
    logic [((`DATA_WIDTH/8)-1):0] PSTRB;

	clocking driver_cb @(posedge PCLK);
      	default input #0 output #0;
		output PSEL,PENABLE,PWRITE,PADDR,PWDATA,PSTRB;
		input PREADY;
	endclocking : driver_cb

	clocking act_monitor_cb @(posedge PCLK);
        default input #0 output #0;
		input PSEL,PENABLE,PWRITE,PADDR,PWDATA,PSTRB;
    endclocking
  
  clocking pass_monitor_cb @(posedge PCLK);
    	default input #0 output #0;
    	input PRDATA,PSLVERR,PREADY;
  endclocking


	modport DRIVER (clocking driver_cb, input PCLK, PRESETn);
	modport ACT_MONITOR (clocking act_monitor_cb, input PCLK, PRESETn);
    modport PASS_MONITOR (clocking pass_monitor_cb, input PCLK, PRESETn);

endinterface
