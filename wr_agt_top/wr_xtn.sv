class wr_xtn #(parameter DATA_WIDTH=8) extends uvm_sequence_item;
   rand bit [DATA_WIDTH-1:0] wr_data;
   logic full;
   logic overflow;
   rand bit wr_en;
   constraint tag{wr_en dist{1:=7,0:=3};}
   `uvm_object_param_utils_begin(wr_xtn#(DATA_WIDTH))
       `uvm_field_int(wr_data,UVM_ALL_ON|UVM_BIN)
       `uvm_field_int(overflow,UVM_ALL_ON)
       `uvm_field_int(wr_en,UVM_ALL_ON)
       `uvm_field_int(full,UVM_ALL_ON)
   `uvm_object_utils_end
    function new(string name="wr_xtn");
       super.new(name);
    endfunction
endclass
