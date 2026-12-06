class rst_xtn extends uvm_sequence_item;
   rand int unsigned hold;
   rand int unsigned gap;
   bit rst_assert;
   constraint rst{hold inside{[10:50]}; gap inside{[0:500]};}
   `uvm_object_utils_begin(rst_xtn)
       `uvm_field_int(hold,UVM_ALL_ON|UVM_DEC)
       `uvm_field_int(gap,UVM_ALL_ON|UVM_DEC)
       `uvm_field_int(rst_assert,UVM_ALL_ON|UVM_DEC)
   `uvm_object_utils_end
   function new(string name="rst_xtn");
      super.new(name);
   endfunction
endclass
   
   

   
   
