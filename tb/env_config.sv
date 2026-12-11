class env_config extends uvm_object;
`uvm_object_utils(env_config)
bit has_scoreboard=1;
bit has_rst_agt=1;
bit has_wr_agt=1;
bit has_rd_agt=1;
bit has_virtual_sequencer=1;
rst_agt_config rst_cfg;
wr_agt_config wr_cfg;
rd_agt_config rd_cfg;
function new(string name="env_config");
   super.new(name);
endfunction
endclass
