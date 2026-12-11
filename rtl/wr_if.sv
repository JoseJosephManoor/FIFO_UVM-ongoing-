//interface for write agent
interface wr_if#(parameter DATA_WIDTH=8)(
input logic wclk,
input logic reset);
//signal list
logic overflow;
logic[DATA_WIDTH-1:0] wr_data;
logic full;
logic wr_en;
//clocking block for driver
clocking drv_cb @(posedge wclk);
   default input #1step output #1;
   input reset;
   output wr_data;
   output wr_en;
endclocking
//clocking block for monitor
clocking mon_cb @(posedge wclk);
   default input #1step output #1;
   input reset, overflow, wr_data, wr_en,full;
endclocking
//modports for driver and monitor
modport DRV(clocking drv_cb);
modport MON(clocking mon_cb);
endinterface
