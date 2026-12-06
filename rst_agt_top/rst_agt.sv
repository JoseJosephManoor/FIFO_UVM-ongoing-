typedef uvm_sequencer#(rst_xtn) rst_sequencer;
class rst_agt extends uvm_agent;
`uvm_component_utils(rst_agt)
rst_sequencer seqrh;
rst_monitor monh;
rst_driver drvh;
function new(string name="rst_agt",uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   monh=rst_monitor::type_id::create("monh",this);
   seqrh=rst_sequencer::type_id::create("seqrh",this);
   drvh=rst_driver::type_id::create("drvh",this);
endfunction
function void connect_phase(uvm_phase phase);
   drvh.seq_item_port.connect(seqrh.seq_item_export);
endfunction
endclass
