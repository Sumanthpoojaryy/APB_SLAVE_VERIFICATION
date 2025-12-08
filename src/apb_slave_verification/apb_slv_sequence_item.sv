

class apb_slv_sequence_item extends uvm_sequence_item;
	rand bit PSEL;
	rand bit PENABLE;
	rand bit PWRITE;
	rand bit [`ADDR_WIDTH-1:0] PADDR;
	rand bit [`DATA_WIDTH-1:0] PWDATA;
    rand bit [((`DATA_WIDTH/8)-1):0] PSTRB;

    bit [`DATA_WIDTH-1:0] PRDATA;
	bit PREADY;
	bit PSLVERR;

  `uvm_object_utils_begin(apb_slv_sequence_item)
    	`uvm_field_int(PSEL,UVM_ALL_ON | UVM_DEC)
    	`uvm_field_int(PENABLE,UVM_ALL_ON| UVM_DEC)
    	`uvm_field_int(PWRITE,UVM_ALL_ON | UVM_DEC)
		`uvm_field_int(PADDR,UVM_ALL_ON | UVM_DEC)
		`uvm_field_int(PSTRB,UVM_ALL_ON | UVM_DEC)

		`uvm_field_int(PWDATA,UVM_ALL_ON | UVM_DEC)
  `uvm_field_int(PREADY,UVM_ALL_ON | UVM_DEC)
    	`uvm_field_int(PSLVERR,UVM_ALL_ON | UVM_DEC)
  `uvm_field_int(PRDATA,UVM_ALL_ON | UVM_DEC)
	`uvm_object_utils_end

  function new(string name = "apb_slv_sequence_item");
		super.new(name);
	endfunction : new
endclass 
