bind apb_slv_interface apb_slv_assertion assertion_inst( 
  .PCLK(PCLK),
  .PRESETn(PRESETn),
  .PSTRB(PSTRB),
  .PSEL(PSEL),
  .PENABLE(PENABLE),
  .PWRITE(PWRITE),
  .PWDATA(PWDATA),
  .PADDR(PADDR),
  .PRDATA(PRDATA),
  .PREADY(PREADY),
  .PSLVERR(PSLVERR)
);
