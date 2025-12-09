`uvm_analysis_imp_decl(_active_mon)
`uvm_analysis_imp_decl(_passive_mon)
class apb_slv_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(apb_slv_scoreboard)
  virtual apb_slv_interface vif;
  uvm_analysis_imp_active_mon#(apb_slv_sequence_item,apb_slv_scoreboard) act_mon_imp;
  uvm_analysis_imp_passive_mon#(apb_slv_sequence_item,apb_slv_scoreboard) pass_mon_imp;
  
  apb_slv_sequence_item active_monitor_seq[$];
  apb_slv_sequence_item passive_monitor_seq[$];
  
  apb_slv_sequence_item input_seq;
  apb_slv_sequence_item actual_seq;
  
  int match,mismatch;
  
  reg [`DATA_WIDTH-1:0] mem [0:`MEM_DEPTH-1];

  function new(string name ="apb_slv_scoreboard",uvm_component parent = null);
    super.new(name,parent);
    act_mon_imp = new("act_mon_imp",this);
    pass_mon_imp = new("pass_mon_imp",this);
  endfunction

  function void build_phase(uvm_phase phase);
   if(!uvm_config_db #(virtual apb_slv_interface)::get(this, "", "vif", vif))
     `uvm_fatal(get_type_name(), $sformatf("Note set at top"));
  endfunction
  
  function write_active_mon(apb_slv_sequence_item t);
    active_monitor_seq.push_back(t);
  endfunction
  
  function write_passive_mon(apb_slv_sequence_item t);
    passive_monitor_seq.push_back(t);
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
    wait(active_monitor_seq.size() > 0 && passive_monitor_seq.size() > 0);
    input_seq = active_monitor_seq.pop_front();
    actual_seq = passive_monitor_seq.pop_front();
    compute_and_compare(input_seq,actual_seq);
    end
  endtask
  
  task compute_and_compare(apb_slv_sequence_item inp,apb_slv_sequence_item act);
   bit [`DATA_WIDTH-1:0] exp_rdata;
    bit                    exp_pslverr;

    exp_rdata   = '0;
    exp_pslverr = 0;
    if(vif.PRESETn)begin
    if (inp.PENABLE && inp.PWRITE) begin

      if (inp.PADDR < `MEM_DEPTH) begin
        exp_pslverr = 0;

        for (int i = 0; i < `DATA_WIDTH/8; i++) begin
          if (inp.PSTRB[i]) begin
            mem[inp.PADDR][i*8 +: 8] = inp.PWDATA[i*8 +: 8];
          end
        end

      end else begin
        exp_pslverr = 1;
      end

      if (act.PSLVERR === exp_pslverr) begin
        match++;
        `uvm_info("SB", $sformatf("WRITE MATCH: ACT_PSLVERR=%0b EXP_PSLVERR=%0b",
                                  act.PSLVERR, exp_pslverr), UVM_LOW)
      end else begin
        mismatch++;
        `uvm_error("SB", $sformatf("WRITE MISMATCH: ACT_PSLVERR=%0b EXP_PSLVERR=%0b",
                                   act.PSLVERR, exp_pslverr))
      end
    end

    else if (inp.PENABLE && !inp.PWRITE) begin

      if (inp.PADDR < `MEM_DEPTH) begin
        exp_pslverr = 0;
        exp_rdata   = mem[inp.PADDR];
      end else begin
        exp_pslverr = 1;
        exp_rdata   = '0;   
      end
      if(exp_pslverr)begin
      	if ( act.PSLVERR) begin
        	match++;
        	`uvm_info("SB", $sformatf("READ MATCH: ACT_RDATA=%0d ACT_PSLVERR=%0d  EXP_RDATA=%0d EXP_PSLVERR=%0d",
                                  act.PRDATA, act.PSLVERR, exp_rdata, exp_pslverr), UVM_LOW)
      	end else begin
        	mismatch++;
        	`uvm_error("SB", $sformatf("READ MISMATCH:\n  ACT_RDATA=%0d ACT_PSLVERR=%0d\n  EXP_RDATA=%0d EXP_PSLVERR=%0d",
                                   act.PRDATA, act.PSLVERR, exp_rdata, exp_pslverr))
      	end
      end
      else begin
        if ( {act.PRDATA, act.PSLVERR} === {exp_rdata, exp_pslverr} ) begin
        	match++;
        	`uvm_info("SB", $sformatf("READ MATCH: ACT_RDATA=%0d ACT_PSLVERR=%0d  EXP_RDATA=%0d EXP_PSLVERR=%0d",
                                  act.PRDATA, act.PSLVERR, exp_rdata, exp_pslverr), UVM_LOW)
      	end else begin
        	mismatch++;
        	`uvm_error("SB", $sformatf("READ MISMATCH:\n  ACT_RDATA=%0d ACT_PSLVERR=%0d\n  EXP_RDATA=%0d EXP_PSLVERR=%0d",
                                   act.PRDATA, act.PSLVERR, exp_rdata, exp_pslverr))
      	end
      end
    end
   end
   else begin
     foreach(mem[i])begin
       mem[i] = 0;
     end
   end
  endtask

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SB", $sformatf("SCOREBOARD SUMMARY : MATCH=%0d MISMATCH=%0d",
                              match, mismatch), UVM_LOW)
  endfunction

endclass
