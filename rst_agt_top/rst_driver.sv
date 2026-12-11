class rst_driver extends uvm_driver #(rst_xtn);
   `uvm_component_utils(rst_driver)
    virtual rst_if vif;
    rst_agt_config m_cfg;
    function new(string name="rst_driver", uvm_component parent);
       super.new(name,parent);
    endfunction
    function void build_phase(uvm_phase phase);
       super.build_phase(phase);
       if(!uvm_config_db #(rst_agt_config)::get(this,"","rst_agt_config",m_cfg))
           `uvm_fatal("RST DRIVER","unable to get config class through config_db")
    endfunction
    function void connect_phase(uvm_phase phase);
       vif=m_cfg.vif;
    endfunction
    task run_phase(uvm_phase phase);
       vif.apply_reset(0);
       forever
       begin
          seq_item_port.get_next_item(req);
          `uvm_info("RST DRIVER",req.sprint,UVM_MEDIUM)
          #(req.gap);
          `uvm_info("RST DRIVER","RESET is asserted",UVM_MEDIUM)
          m_cfg.rst_drv_data++;
          vif.apply_reset(req.hold);
          `uvm_info("RST_DRIVER","RESET is released",UVM_MEDIUM)
          seq_item_port.item_done();
       end
    endtask
   function void report_phase(uvm_phase phase);
      `uvm_info(get_type_name(),$sformatf("Report:Rst driver sent %0d transactions",m_cfg.rst_drv_data),UVM_LOW)
   endfunction
   
endclass 


