class wr_agt_config extends uvm_object;
`uvm_object_utils(wr_agt_config)
virtual wr_if vif;
uvm_active_passive_enum is_active=UVM_ACTIVE;
static int wr_mon_data=0;
static int wr_drv_data=0;
function new(string name="wr_agt_config");
   super.new(name);
endfunction
endclass
