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
  property reset_check;
    @(posedge PCLK) !PRESETn |=> (PRDATA == 0 && PSLVERR == 0);
  endproperty

  assert property(reset_check)
  else
    $error("PRESETn Assertion Failed");

  // FUNCTIONALITY CHECK

  ///1
  property write_check;
    @(posedge PCLK) disable iff(!PRESETn)
      (PSEL && PENABLE && PWRITE) |=>
      ($stable(PWDATA) && $stable(PADDR)) until (!PENABLE && PREADY);
  endproperty

  assert property(write_check)
  else
    $error("write_check Assertion Failed");

  ///2
  property read_check;
    @(posedge PCLK) disable iff(!PRESETn)
      (PSEL && PENABLE && !PWRITE) |=>
      ($stable(PADDR)) until (!PENABLE && PREADY);
  endproperty

  assert property(read_check)
  else
    $error("read_check Assertion Failed");

  // SLVERR CHECK
  property slave_err;
    @(posedge PCLK) disable iff(!PRESETn)
      (PENABLE && PREADY && (PADDR > `MEM_DEPTH)) |-> PSLVERR;
  endproperty

  assert property(slave_err)
  else
    $error("SLVERR Assertion Failed");

  // SLVERR VALIDITY
  property slave_err_validity;
    @(posedge PCLK) disable iff(!PRESETn)
      PSLVERR |-> (PSEL && PENABLE && PREADY);
  endproperty

  assert property(slave_err_validity)
  else
    $error("SLVERR VALID Assertion Failed");

endinterface

