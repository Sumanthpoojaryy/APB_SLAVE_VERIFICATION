interface apb_slv_assertion(
  PCLK, PRESETn, PSEL, PENABLE, PWRITE, PSTRB, PWDATA, PADDR, PRDATA, PREADY, PSLVERR
);

  input PCLK;
  input PRESETn;
  input [(`DATA_WIDTH/8)-1:0] PSTRB;
  input PSEL;
  input PENABLE;
  input PWRITE;
  input [`DATA_WIDTH-1:0] PWDATA;
  input [`ADDR_WIDTH-1:0] PADDR;
  input [`DATA_WIDTH-1:0] PRDATA;
  input PREADY;
  input PSLVERR;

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
  
  property unknown_check;
    @(posedge PCLK) disable iff(!PRESETn)
       !($isunknown(PENABLE) && $isunknown(PSEL)&& $isunknown(PADDR) && $isunknown(PWDATA)&& $isunknown(PWRITE) && $isunknown(PSTRB)&& $isunknown(PSLVERR) && $isunknown(PRDATA) && $isunknown(PREADY));
  endproperty


  property slaveerr_check;
   @(posedge PCLK) disable iff(!PRESETn) (PENABLE && PSEL && PREADY && (PADDR > `MEM_DEPTH)) |-> PSLVERR;
  endproperty

  //SLVERR VALIDITY
  
  property slave_err_validity;
   @(posedge PCLK) disable iff(!PRESETn) PSLVERR |-> (PSEL && PENABLE && PREADY);
  endproperty



assert property(unknown_check)
  else
    $error("one of the input signal is unknown");


assert property(slaveerr_check)
  else
   $error("SLVERR is not Asserted");

assert property(slave_err_validity)
  else
   $error("SLVERR VALID Assertion Failed");

endinterface

