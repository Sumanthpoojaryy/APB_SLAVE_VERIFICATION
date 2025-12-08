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

// RESET CHECK
 // RESET CHECK
always_comb begin
  if (!PRESETn) begin
    $display("PRDATA = %0d || PSLVERR = %0d || PREADY = %0d",
             PRDATA, PSLVERR, PREADY);

    if (!$isunknown({PRDATA, PSLVERR, PREADY})) begin

      assert (PRDATA == 0 && PSLVERR == 0 )
      begin
      end
      else begin
        $info("Output signals are not in default during the reset");
      end

    end
  end
end
  

  property stable_during_write;
    @(posedge PCLK) disable iff(!PRESETn) (PSEL && PENABLE && PWRITE) |=>
    ($stable(PWDATA) && $stable(PADDR)) until (!PENABLE && PREADY);
  endproperty

property stable_during_read;
    @(posedge PCLK) disable iff(!PRESETn) (PSEL && PENABLE && !PWRITE) |=>
    ($stable(PADDR)) until (!PENABLE && PREADY);
  endproperty

 

  property slaveerr_check;
   @(posedge PCLK) disable iff(!PRESETn) (PENABLE && PSEL && PREADY && (PADDR > `MEM_DEPTH)) |-> PSLVERR;
  endproperty

  //SLVERR VALIDITY
  
  property slave_err_validity;
   @(posedge PCLK) disable iff(!PRESETn) PSLVERR |-> (PSEL && PENABLE && PREADY);
  endproperty

  
 

assert property(stable_during_write)
  else
    $error("signals are not stable during the write transfer");

assert property(stable_during_read)
  else
    $error("signals are not stable during the read transfer");

assert property(slaveerr_check)
  else
   $error("SLVERR is not Asserted");

assert property(slave_err_validity)
  else
   $error("SLVERR VALID Assertion Failed");

endinterface
