//interface for write agent
interface wr_if;
//Signal list
input logic wclk;
input logic reset;
logic overflow;
logic[7:0] wr_data;
logic wr_en;
//clocking block for driver
clocking drv(@posedge wclk)
   input #1 output #1;
   output wr_data;
   output wr_en;
endclocking
//clocking block for monitor
clocking mon(@posedge wclk)
   input #1 output #1;
   input reset, overflow, wr_data, wr_en;
endclocking
//modports for driver and monitor
modport DRV(clocking drv);
modport MON(clocking mon);
endinterface
