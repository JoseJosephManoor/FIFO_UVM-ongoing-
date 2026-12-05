interface rst_if;
logic reset;
task apply_reset(int hold=5);
   reset=1;
   #hold;
   reset=0;
endtask
endinterface
