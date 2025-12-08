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



class apb_slv_sequence_simple_write extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_simple_write)

  function new(string name = "apb_slv_sequence_simple_write");
    super.new(name);
  endfunction

  task body();
    int addr, data = 5;
    `uvm_do_with(req, {req.PENABLE==1; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;})
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      addr++;
      data+=5;
    end
  endtask
endclass



class apb_slv_sequence_simple_read extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_simple_read)

  function new(string name="apb_slv_sequence_simple_read");
    super.new(name);
  endfunction

  task body();
    int addr;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PWRITE==0; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;})
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      addr+=5;
    end
  endtask

endclass



class apb_slv_sequence_write_read_continous extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_write_read_continous)

  function new(string name="apb_slv_sequence_write_read_continous");
    super.new(name);
  endfunction

  task body();
    int addr = $urandom_range(246,0), data = 5;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;} );
      addr+=2;
      data+=5;
    end
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      addr-=2;
    end
  endtask
endclass



class apb_slv_sequence_strb_enb_write extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_strb_enb_write)

  function new(string name="apb_slv_sequence_strb_enb_write");
    super.new(name);
  endfunction

  task body();
    int addr = $urandom_range(246,0), data;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; /*req.PSTRB==1;*/ req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;} );
      addr+=5;
      data+=50;
    end
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      addr-=5;
    end
  endtask
endclass



class apb_slv_sequence_pslverr extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_pslverr)

  function new(string name="apb_slv_sequence_pslverr");
    super.new(name);
  endfunction

  task body();
    int addr = $urandom_range(`MEM_DEPTH+100,`MEM_DEPTH), data;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;} );
      addr+=5;
      data+=50;
    end
    repeat(`no_of_transaction) begin
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==0; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      addr -=5;
    end
  endtask

endclass



class apb_slv_sequence_write_followed_by_read_1 extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_write_followed_by_read_1)

  function new(string name="apb_slv_sequence_write_followed_by_read_1");
    super.new(name);
  endfunction

  task body();
    int addr, data;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      data = $urandom_range(500,1);
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;} );
       addr++;
    end
  endtask
endclass


class apb_slv_sequence_write_followed_by_read_2 extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_sequence_write_followed_by_read_2)

  function new(string name="apb_slv_sequence_write_followed_by_read_2");
    super.new(name);
  endfunction

  task body();
    int addr, data;
    `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
    repeat(`no_of_transaction) begin
      data = $urandom_range(3221225471,1073741824);
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PSTRB==15; req.PWRITE==1; req.PWDATA==data;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1;} );
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==1; req.PADDR==addr; req.PWRITE==0; });
      `uvm_do_with(req, {req.PENABLE==1; req.PSEL==1; req.PADDR==addr; req.PWRITE==0;});
      `uvm_do_with(req, {req.PENABLE==0; req.PSEL==0;} );
       addr++;
    end
  endtask
endclass



class apb_slv_regression extends uvm_sequence#(apb_slv_sequence_item);
  `uvm_object_utils(apb_slv_regression)

  apb_slv_sequence seq1;
  apb_slv_sequence_simple_write seq2;
  apb_slv_sequence_simple_read seq3;
  apb_slv_sequence_write_read_continous seq4;
  apb_slv_sequence_strb_enb_write seq5;
  apb_slv_sequence_pslverr seq6;
  apb_slv_sequence_write_followed_by_read_1 seq7;
  apb_slv_sequence_write_followed_by_read_2 seq8;

  function new(string name="apb_slv_regression");
    super.new(name);
  endfunction

  task body();
    //`uvm_do(seq1);
    `uvm_do(seq2);
    `uvm_do(seq3);
    `uvm_do(seq4);
    `uvm_do(seq5);
    `uvm_do(seq6);
    `uvm_do(seq7);
    `uvm_do(seq8);
  endtask
endclass

