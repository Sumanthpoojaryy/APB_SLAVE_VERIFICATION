class apb_slv_active_monitor extends uvm_monitor;

	apb_slv_sequence_item seq_item;
	virtual apb_slv_interface vif;
    event active_monitor_trigger;
  uvm_analysis_port #(apb_slv_sequence_item) act_mon_port;

	`uvm_component_utils(apb_slv_active_monitor)

	function new(string name = "apb_slv_active_monitor", uvm_component parent = null);
		super.new(name, parent);
      act_mon_port = new("act_mon_port", this);
	endfunction 

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
      if(!uvm_config_db #(virtual apb_slv_interface)::get(this, "", "vif", vif))
			`uvm_fatal(get_type_name(), $sformatf("Not set at top"));
      uvm_config_db#(event)::get(this,"","active_monitor_trigger",active_monitor_trigger);
	endfunction 

	 task run_phase(uvm_phase phase);
       repeat(1)@(vif.act_monitor_cb);
        seq_item = apb_slv_sequence_item::type_id::create("seq_item");
		forever
		begin
          	@(active_monitor_trigger);
		    seq_item.PSEL = vif.PSEL;
			seq_item.PENABLE = vif.PENABLE;
			seq_item.PWRITE = vif.PWRITE;
			seq_item.PADDR = vif.PADDR;
			seq_item.PWDATA = vif.PWDATA;
			seq_item.PSTRB = vif.PSTRB;
          `uvm_info("ACTIVE_MONITOR",$sformatf("CAPTRING sequence_item @=%0t",$time),UVM_MEDIUM)
            seq_item.print();
			act_mon_port.write(seq_item);
		end
	endtask 
endclass : apb_slv_active_monitor
