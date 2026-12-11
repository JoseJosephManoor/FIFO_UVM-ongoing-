class rd_seqs extends uvm_sequence;
 `uvm_object_utils(rd_seqs)
 function new(string name="rd_seqs");
    super.new(name);
 endfunction
 task body();
    read_xtn req=read_xtn::type_id::create("req");
   start_item(req);
   assert(req.randomize);
   finish_item(req);
 endtask
endclass

