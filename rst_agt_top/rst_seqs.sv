class rst_seqs extends uvm_sequence;
`uvm_object_utils(rst_seqs)
function new(string name="rst_seqs");
super.new(name);
endfunction

task body();
   rst_xtn req=rst_xtn::type_id::create("req");
   start_item(req);
   assert(req.randomize());
   finish_item(req);
endtask
endclass


