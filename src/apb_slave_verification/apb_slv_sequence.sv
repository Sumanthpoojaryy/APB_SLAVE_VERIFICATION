
class apb_slv_sequence extends uvm_sequence #(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence)

  function new(string name = "apb_slv_sequence");
    super.new(name);
  endfunction : new

  virtual task body();
      req = apb_slv_sequence_item::type_id::create("req");
      repeat(`no_of_transaction*2) begin
        wait_for_grant();
        assert(req.randomize());
      send_request(req);
      wait_for_item_done();
      end
  endtask : body

endclass : apb_slv_sequence



class apb_slv_simple_write extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_simple_write)

  function new(string name = "apb_slv_simple_write");
    super.new(name);
  endfunction

  task body();
    int addr, data = 5;
    `uvm_do_with(req, {req.PENABLE==1; req.PSEL==0; req.PWRITE==1;});
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PWRITE==1;});
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      addr++;
      data+=5;
    end
  endtask
endclass



class apb_slv_simple_read extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_simple_read)

  function new(string name="apb_slv_simple_read");
    super.new(name);
  endfunction

  task body();
    int addr;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;req.PWRITE==0; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      addr+=1;
    end
  endtask

endclass

class apb_slv_strobe extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_strobe)

  function new(string name="apb_slv_strobe");
    super.new(name);
  endfunction

  task body();
    int data,addr;
    repeat(`no_of_transaction) begin
      data = $urandom_range(0,1717986917);
      addr = $urandom_range(128,0);
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
    end
  endtask
endclass



class apb_slv_write_pslverr extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_write_pslverr)

  function new(string name="apb_slv_write_pslverr");
    super.new(name);
  endfunction

  task body();
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR inside{[129:256]}; req.PWRITE==1; req.PWDATA inside {[1717986918:3435973835]};});
    end
  endtask

endclass



class apb_slv_read_pslverr extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils( apb_slv_read_pslverr)

  function new(string name="apb_slv_read_pslverr");
    super.new(name);
  endfunction

  task body();
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR inside{[257:384]};});
    end
  endtask
endclass


class apb_slv_write_read extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_write_read)

  function new(string name="apb_slv_write_read");
    super.new(name);
  endfunction

  task body();
    int data,addr;
    repeat(`no_of_transaction) begin
      addr = $urandom_range(511,385);
      data = $urandom_range(3435973836,4294967295);
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr;});
    end
  endtask
endclass



class apb_slv_regression extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_regression)

  apb_slv_simple_write seq1;
  apb_slv_simple_read seq2;
  apb_slv_strobe seq3;
  apb_slv_write_pslverr seq4;
  apb_slv_read_pslverr seq5;
  apb_slv_write_read seq6;

  function new(string name="apb_slv_regression");
    super.new(name);
  endfunction

  task body();
    `uvm_do(seq1);
    `uvm_do(seq2);
    `uvm_do(seq3);
    `uvm_do(seq4);
    `uvm_do(seq5);
    `uvm_do(seq6);
  endtask
endclass

