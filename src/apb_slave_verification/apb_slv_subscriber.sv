`uvm_analysis_imp_decl(_act_mon)
class apb_slv_subscriber extends uvm_subscriber#(apb_slv_sequence_item);

  uvm_analysis_imp_act_mon#(apb_slv_sequence_item, apb_slv_subscriber) act_mon_imp;

	apb_slv_sequence_item input_trans, output_trans;
	real input_coverage, output_coverage;

	`uvm_component_utils(apb_slv_subscriber)

	covergroup input_cov();
		PSELX: coverpoint input_trans.PSEL;
		PENABLE: coverpoint input_trans.PENABLE;
		PWRITE: coverpoint input_trans.PWRITE;
      PADDR: coverpoint input_trans.PADDR{
        									option.auto_bin_max = 5;
					                      }
		PWDATA: coverpoint input_trans.PWDATA{
          									   option.auto_bin_max = 5;
	                                         }
		PSTRB: coverpoint input_trans.PSTRB;
		PADDRxPWDATA: cross PADDR, PWDATA;
	endgroup : input_cov
	
	covergroup output_cov();
		PREADY: coverpoint output_trans.PREADY;
		PSLVERR: coverpoint output_trans.PSLVERR;
		PRDATA: coverpoint output_trans.PRDATA{
          										option.auto_bin_max = 4;
	                                        }
/*          prdata_byte_0: coverpoint output_trans.PRDATA[7:0]  { bins hit = {[0:255]}; }
      prdata_byte_1: coverpoint output_trans.PRDATA[15:8] { bins hit = {[0:255]}; }
      prdata_byte_2: coverpoint output_trans.PRDATA[23:16]{ bins hit = {[0:255]}; }
      prdata_byte_3: coverpoint output_trans.PRDATA[31:24]{ bins hit = {[0:255]}; }
*/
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
