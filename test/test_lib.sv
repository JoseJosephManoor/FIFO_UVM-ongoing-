class rst_agt_test extends uvm_test;
`uvm_component_utils(rst_agt_test)
rst_agt agth;
function new(string name="rst_agt_test", uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   agth=rst_agt::type_id::create("agth",this);
endfunction
function void end_of_elaboration_phase(uvm_phase phase);
   uvm_top.print_topology;
endfunction
task run_phase(uvm_phase phase);
   rst_seqs seqh=rst_seqs::type_id::create("seqh");
   phase.raise_objection(this);
   repeat(5) seqh.start(agth.seqrh);
   phase.drop_objection(this);
endtask
endclass
