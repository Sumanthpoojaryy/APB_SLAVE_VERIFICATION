
class apb_test extends uvm_test;
  `uvm_component_utils(apb_test)

  apb_slv_environment env;
  apb_slv_sequence seq;

  function new(string name="apb_test", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_sequence::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass

class apb_simple_write extends uvm_test;
  `uvm_component_utils(apb_simple_write)

  apb_slv_environment env;
  apb_slv_simple_write seq;

  function new(string name="apb_simple_write", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_simple_write::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_simple_read extends uvm_test;
  `uvm_component_utils(apb_simple_read)

  apb_slv_environment env;
  apb_slv_simple_read seq;

  function new(string name="apb_simple_read", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_simple_read::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_strobe extends uvm_test;
  `uvm_component_utils(apb_strobe)

  apb_slv_environment env;
  apb_slv_strobe seq;

  function new(string name="apb_strobe", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_strobe::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_write_pslverr extends uvm_test;
  `uvm_component_utils(apb_write_pslverr)

  apb_slv_environment env;
  apb_slv_write_pslverr seq;

  function new(string name="apb_write_pslverr", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_write_pslverr::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_read_pslverr extends uvm_test;
  `uvm_component_utils(apb_read_pslverr)

  apb_slv_environment env;
  apb_slv_read_pslverr seq;

  function new(string name="apb_read_pslverr", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_read_pslverr::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_write_read extends uvm_test;
  `uvm_component_utils(apb_write_read)

  apb_slv_environment env;
  apb_slv_write_read seq;

  function new(string name="apb_write_read", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_write_read::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass


class apb_regression extends uvm_test;
  `uvm_component_utils(apb_regression)

  apb_slv_environment env;
  apb_slv_regression seq;

  function new(string name="apb_regression", uvm_component parent=null);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = apb_slv_environment::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = apb_slv_regression::type_id::create("seq");
    seq.start(env.active_agent.sequencer);
    phase.drop_objection(this);
  endtask
endclass

