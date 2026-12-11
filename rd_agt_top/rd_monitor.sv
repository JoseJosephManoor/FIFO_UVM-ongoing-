class rd_monitor extends uvm_monitor;
`uvm_component_utils(rd_monitor)
rd_agt_config m_cfg;
virtual rd_if.MON vif;
uvm_analysis_port #(read_xtn) ap;

function new(string name="rd_monitor",uvm_component parent);
   super.new(name,parent);
   ap=new("ap",this);
endfunction

function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db #(rd_agt_config)::get(this,"","rd_agt_config",m_cfg))
      `uvm_fatal("RD_MONITOR","cannot get rd config class from uvm_config_db")
endfunction

function void connect_phase(uvm_phase phase);
   vif=m_cfg.vif;
endfunction

task run_phase(uvm_phase phase);
   read_xtn xtn;
   forever 
   begin
      @(vif.mon_cb);
      xtn=read_xtn::type_id::create("xtn");
      xtn.underflow=vif.mon_cb.underflow;
      xtn.rd_en=vif.mon_cb.rd_en;
      xtn.rd_data=vif.mon_cb.rd_data;
      xtn.empty=vif.mon_cb.empty;
      m_cfg.rd_mon_data++;
      ap.write(xtn);
      `uvm_info("RD_MONITOR",$sformatf("Monitor: %s\n",xtn.sprint),UVM_MEDIUM)
   end
endtask

function void report_phase(uvm_phase phase);
   `uvm_info(get_type_name(), $sformatf("Report: read monitor collected %0d transactions",m_cfg.rd_mon_data),UVM_LOW)
endfunction
endclass

