`uvm_analysis_imp_decl(_act_mon)
class apb_slv_subscriber extends uvm_subscriber#(apb_slv_sequence_item);

  uvm_analysis_imp_act_mon#(apb_slv_sequence_item, apb_slv_subscriber) act_mon_imp;

	apb_slv_sequence_item input_trans, output_trans;
	real input_coverage, output_coverage;

	`uvm_component_utils(apb_slv_subscriber)

	covergroup input_cov();
		SLAVE_SELECT: coverpoint input_trans.PSEL;
		ENABLE_CHECK: coverpoint input_trans.PENABLE;
		WRITE_READ_CHECK: coverpoint input_trans.PWRITE;
      ADDRESS_CHECK: coverpoint input_trans.PADDR{
        									option.auto_bin_max = 3;
					                      }
		WRITE_DATA_CHECK: coverpoint input_trans.PWDATA{
          									   option.auto_bin_max = 3;
	                                         }
		STROBE_CHECK: coverpoint input_trans.PSTRB;
		PADDRxPWRITE: cross ADDRESS_CHECK,WRITE_READ_CHECK;
	endgroup : input_cov
	
	covergroup output_cov();
		PREADY_CHECK: coverpoint output_trans.PREADY;
		SLV_ERROR_CHECK: coverpoint output_trans.PSLVERR;
		READ_DATA_CHECK: coverpoint output_trans.PRDATA{
          										option.auto_bin_max = 3;
	                                        }
	endgroup : output_cov

  function new (string name = "apb_slv_subscriber", uvm_component parent = null);
		super.new(name, parent);
		act_mon_imp = new("act_mon_imp", this);
		input_cov = new();
		output_cov = new();
	endfunction : new

  
  function void write(apb_slv_sequence_item t);
		output_trans = t;
		output_cov.sample();
	endfunction 
  
  function void write_act_mon(apb_slv_sequence_item t);
		input_trans = t;
		input_cov.sample();
	endfunction 


	function void extract_phase(uvm_phase phase);
		super.extract_phase(phase);
		input_coverage = input_cov.get_coverage();
		output_coverage = output_cov.get_coverage();
	endfunction : extract_phase

	function void report_phase(uvm_phase phase);
      super.report_phase(phase);
			`uvm_info(get_type_name(), $sformatf("[Input]: Coverage --> %0.2f", input_coverage), UVM_MEDIUM);
	    `uvm_info(get_type_name(), $sformatf("[Output]: Coverage --> %0.2f", output_coverage), UVM_MEDIUM);
	endfunction : report_phase

endclass : apb_slv_subscriber
