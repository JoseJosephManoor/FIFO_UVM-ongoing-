class rd_xtn #(parameter DATA_WIDTH=8) extends uvm_sequence_item;
   logic [DATA_WIDTH-1:0] rd_data;
   logic underflow;
   logic empty;
   rand bit rd_en;
   constraint tag{rd_en dist{1:=7,0:=3};}
   `uvm_object_param_utils_begin(rd_xtn#(DATA_WIDTH))
       `uvm_field_int(rd_data,UVM_ALL_ON|UVM_BIN)
       `uvm_field_int(underflow,UVM_ALL_ON)
       `uvm_field_int(rd_en,UVM_ALL_ON)
       `uvm_field_int(empty,UVM_ALL_ON)
   `uvm_object_utils_end
    function new(string name="rd_xtn");
       super.new(name);
    endfunction
endclass

