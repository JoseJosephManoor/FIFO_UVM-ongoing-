typedef uvm_sequencer#(rst_xtn) rst_sequencer;
class rst_agt extends uvm_agent;
`uvm_component_utils(rst_agt)
rst_sequencer seqrh;
rst_monitor monh;
rst_driver drvh;
rst_agt_config m_cfg;
function new(string name="rst_agt",uvm_component parent);
   super.new(name,parent);
endfunction
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db #(rst_agt_config):: get(this,"","rst_agt_config",m_cfg))
      `uvm_fatal(get_type_name(),"Cannot get config class. Have u set it?")
   monh=rst_monitor::type_id::create("monh",this);
   if(m_cfg.is_active)
   begin
      seqrh=rst_sequencer::type_id::create("seqrh",this);
      drvh=rst_driver::type_id::create("drvh",this);
   end
endfunction
function void connect_phase(uvm_phase phase);
   if(m_cfg.is_active)
      drvh.seq_item_port.connect(seqrh.seq_item_export);
endfunction
endclass
