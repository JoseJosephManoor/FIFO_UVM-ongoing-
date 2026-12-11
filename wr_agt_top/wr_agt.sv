typedef uvm_sequencer #(write_xtn) wr_sequencer;
class wr_agt extends uvm_agent;
   `uvm_component_utils(wr_agt)
   wr_sequencer seqrh;
   wr_monitor monh;
   wr_driver drvh;
   wr_agt_config m_cfg;
   function new(string name="wr_agt",uvm_component parent);
      super.new(name,parent);
   endfunction
   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      if(!uvm_config_db #(wr_agt_config)::get(this,"","wr_agt_config",m_cfg))
          `uvm_fatal(get_type_name(),"COuldnt get config class. Have u set it?")
      monh=wr_monitor::type_id::create("monh",this);
      if(m_cfg.is_active)
      begin
         drvh=wr_driver::type_id::create("drvh",this);
         seqrh=wr_sequencer::type_id::create("seqrh",this);
      end
   endfunction
   function void connect_phase(uvm_phase phase);
   if(m_cfg.is_active)
      drvh.seq_item_port.connect(seqrh.seq_item_export);
   endfunction
endclass
