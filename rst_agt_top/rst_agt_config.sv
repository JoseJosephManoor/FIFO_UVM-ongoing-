class rst_agt_config extends uvm_object;
`uvm_object_utils(rst_agt_config)
virtual rst_if vif;
uvm_active_passive_enum is_active=UVM_ACTIVE;
static int rst_mon_data=0;
static int rst_drv_data=0;
function new(string name="rst_agt_config");
   super.new(name);
endfunction
endclass
