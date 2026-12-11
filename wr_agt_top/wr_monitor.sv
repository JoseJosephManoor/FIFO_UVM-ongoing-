class wr_monitor extends uvm_monitor;
`uvm_component_utils(wr_monitor)
virtual wr_if.MON vif;
wr_agt_config m_cfg;
uvm_analysis_port #(write_xtn) ap;

function new(string name="wr_monitor",uvm_component parent);
   super.new(name,parent);
   ap=new("ap",this);
endfunction

function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db #(wr_agt_config)::get(this,"","wr_agt_config",m_cfg))
      `uvm_fatal("WR_MONITOR","cannot get config class from uvm_config_db")
endfunction

function void connect_phase(uvm_phase phase);
   vif=m_cfg.vif;
endfunction

task run_phase(uvm_phase phase);
   write_xtn xtn;
   forever 
   begin
      @(vif.mon_cb);
      xtn=write_xtn::type_id::create("xtn");
      xtn.overflow=vif.mon_cb.overflow;
      xtn.wr_en=vif.mon_cb.wr_en;
      xtn.wr_data=vif.mon_cb.wr_data;
      xtn.full=vif.mon_cb.full;
      m_cfg.wr_mon_data++;
      ap.write(xtn);
      `uvm_info("WR_MONITOR",$sformatf("Monitor: %s\n",xtn.sprint),UVM_MEDIUM)
   end
endtask

function void report_phase(uvm_phase phase);
   `uvm_info(get_full_name(),$sformatf("Report:Write monitor collected %0d transaction",m_cfg.wr_mon_data), UVM_LOW)
endfunction

endclass
