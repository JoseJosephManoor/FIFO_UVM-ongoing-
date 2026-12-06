class rst_monitor extends uvm_monitor;
`uvm_component_utils(rst_monitor)
virtual rst_if vif;
uvm_analysis_port #(rst_xtn) ap;
function new(string name="rst_monitor",uvm_component parent);
   super.new(name,parent);
   ap=new("ap",this);
endfunction
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db #(virtual rst_if)::get(this,"","rst_if",vif))
      `uvm_fatal("RST_MON","Cannot get rst_if from config_db")
endfunction
task run_phase(uvm_phase phase);
   rst_xtn xtnh;
   forever
   begin
      @(posedge vif.reset);
      xtnh=rst_xtn::type_id::create("xtnh");
      xtnh.rst_assert=1;
      `uvm_info("RST_MON","Reset Asserted",UVM_MEDIUM)
      ap.write(xtnh);
      @(negedge vif.reset);
      xtnh=rst_xtn::type_id::create("xtnh");
      xtnh.rst_assert=0;
      `uvm_info("RST_MON","Reset Released",UVM_MEDIUM)
      ap.write(xtnh);
   end
endtask
endclass
