class rst_driver extends uvm_driver #(rst_xtn);
   `uvm_component_utils(rst_driver)
    virtual rst_if vif;
    function new(string name="rst_driver", uvm_component parent);
       super.new(name,parent);
    endfunction
    function void build_phase(uvm_phase phase);
       super.build_phase(phase);
       if(!uvm_config_db #(virtual rst_if)::get(this,"","rst_if",vif))
           `uvm_fatal("RST DRIVER","unable to get interface through config_db")
    endfunction
    task run_phase(uvm_phase phase);
       forever
       begin
          seq_item_port.get_next_item(req);
          `uvm_info("RST DRIVER",req.sprint,UVM_MEDIUM)
          #(req.gap);
          `uvm_info("RST DRIVER","RESET is asserted",UVM_MEDIUM)
          vif.apply_reset(req.hold);
          `uvm_info("RST_DRIVER","RESET is released",UVM_MEDIUM)
          seq_item_port.item_done();
       end
    endtask
endclass 

