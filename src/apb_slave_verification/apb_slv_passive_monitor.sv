class apb_slv_passive_monitor extends uvm_monitor;

	apb_slv_sequence_item seq_item;
	virtual apb_slv_interface vif;
   event passive_monitor_trigger;
  uvm_analysis_port #(apb_slv_sequence_item) pass_mon_port;

	`uvm_component_utils(apb_slv_passive_monitor)

	function new(string name = "apb_slv_passive_monitor", uvm_component parent = null);
		super.new(name, parent);
      pass_mon_port = new("pass_mon_port", this);
	endfunction : new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
      if(!uvm_config_db #(virtual apb_slv_interface)::get(this, "", "vif", vif))
			`uvm_fatal(get_type_name(), $sformatf("Not set at top"));
      uvm_config_db#(event)::get(this,"","passive_monitor_trigger",passive_monitor_trigger);
	endfunction : build_phase

	 task run_phase(uvm_phase phase);
      seq_item = apb_slv_sequence_item::type_id::create("seq_item");
		forever
		begin
          @(passive_monitor_trigger);
			seq_item.PRDATA = vif.PRDATA;
			seq_item.PREADY = vif.PREADY;
			seq_item.PSLVERR = vif.PSLVERR;
          `uvm_info("PASSIVE_MONITOR",$sformatf("CAPTRING sequence_item @=%0t",$time),UVM_MEDIUM)
            seq_item.print();
			pass_mon_port.write(seq_item);
		end
	endtask : run_phase
endclass : apb_slv_passive_monitor
