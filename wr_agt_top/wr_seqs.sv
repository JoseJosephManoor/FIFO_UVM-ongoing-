class wr_seqs extends uvm_sequence;
 `uvm_object_utils(wr_seqs)
 function new(string name="wr_seqs");
    super.new(name);
 endfunction
 task body();
    write_xtn req=write_xtn::type_id::create("req");
   start_item(req);
   assert(req.randomize);
   finish_item(req);
 endtask
endclass

