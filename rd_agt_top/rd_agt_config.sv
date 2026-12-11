class rd_agt_config extends uvm_object;
`uvm_object_utils(rd_agt_config)
virtual rd_if vif;
uvm_active_passive_enum is_active=UVM_ACTIVE;
static int rd_mon_data=0;
static int rd_drv_data=0;
function new(string name="rd_agt_config");
   super.new(name);
endfunction
endclass
