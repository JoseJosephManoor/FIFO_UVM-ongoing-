class rst_monitor extends uvm_monitor;
`uvm_component_utils(rst_monitor)
virtual rst_if vif;
rst_agt_config m_cfg;
uvm_analysis_port #(rst_xtn) ap;
function new(string name="rst_monitor",uvm_component parent);
   super.new(name,parent);
   ap=new("ap",this);
endfunction
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db #(rst_agt_config)::get(this,"","rst_agt_config",m_cfg))
      `uvm_fatal("RST_MON","Cannot get rst_config class from config_db")
endfunction
function void connect_phase(uvm_phase phase);
   vif=m_cfg.vif;
endfunction
task run_phase(uvm_phase phase);
   rst_xtn xtnh;
   forever
   begin
      @(posedge vif.reset);
      xtnh=rst_xtn::type_id::create("xtnh");
      xtnh.rst_assert=1;
      m_cfg.rst_mon_data++;
      `uvm_info("RST_MON","Reset Asserted",UVM_MEDIUM)
      ap.write(xtnh);
      @(negedge vif.reset);
      xtnh=rst_xtn::type_id::create("xtnh");
      xtnh.rst_assert=0;
      `uvm_info("RST_MON","Reset Released",UVM_MEDIUM)
      ap.write(xtnh);
   end
endtask
function void report_phase(uvm_phase phase);
   `uvm_info(get_full_name(), $sformatf("Report:rst monitored collected %0d transactions",m_cfg.rst_mon_data), UVM_LOW)
endfunction
endclass
