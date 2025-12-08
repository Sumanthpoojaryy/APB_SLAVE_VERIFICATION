
class apb_slv_driver extends uvm_driver #(apb_slv_sequence_item);

  virtual apb_slv_interface vif;
  event active_monitor_trigger;
  event passive_monitor_trigger;
	`uvm_component_utils(apb_slv_driver)
	
	function new(string name = "apb_slv_driver", uvm_component parent = null);
		super.new(name, parent);
	endfunction : new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
      if(!uvm_config_db #(virtual apb_slv_interface)::get(this, "", "vif", vif))
			`uvm_fatal(get_type_name(), $sformatf("Note set at top"));
       uvm_config_db#(event)::get(this,"","active_monitor_trigger",active_monitor_trigger);
      uvm_config_db#(event)::get(this,"","passive_monitor_trigger",passive_monitor_trigger);
	endfunction : build_phase

  virtual task run_phase(uvm_phase phase);
		@(vif.driver_cb);
		forever
		begin
			seq_item_port.get_next_item(req);
			drive();
			seq_item_port.item_done();
		end
	endtask : run_phase

	virtual task drive();
      if(req.PENABLE)begin
        wait(vif.PREADY);
        vif.PADDR <= req.PADDR;
        vif.PSEL <= req.PSEL;
        vif.PENABLE <= req.PENABLE;
        vif.PWRITE <= req.PWRITE;
        vif.PWDATA <= req.PWDATA;
        vif.PSTRB <= req.PSTRB;
        req.print();
        @(vif.driver_cb);
        ->active_monitor_trigger;
       `uvm_info("DRIVER",$sformatf("driving sequence_item @=%0t",$time),UVM_MEDIUM)
        if(req.PSEL && req.PENABLE)begin
          @(vif.driver_cb);
           ->passive_monitor_trigger;
        end
      end
      else begin
        vif.PADDR <= req.PADDR;
        vif.PSEL <= req.PSEL;
        vif.PENABLE <= req.PENABLE;
        vif.PWRITE <= req.PWRITE;
        vif.PWDATA <= req.PWDATA;
        vif.PSTRB <= req.PSTRB;
        req.print();
        @(vif.driver_cb);
        ->active_monitor_trigger;
       `uvm_info("DRIVER",$sformatf("driving sequence_item @=%0t",$time),UVM_MEDIUM)
      end
	endtask : drive
endclass : apb_slv_driver

