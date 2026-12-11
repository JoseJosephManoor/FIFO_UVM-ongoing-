//interface for read agent
interface rd_if#(parameter DATA_WIDTH=8) (input logic rclk,input logic reset);
//signals list for read agent
logic rd_en;
logic underflow;
logic empty;
logic[DATA_WIDTH-1:0] rd_data;
//Clocking block for driver
clocking drv_cb @(posedge rclk);
   default input #1step output #1;
   input reset;
   output rd_en;
endclocking
//clocking block for monitor
clocking mon_cb @(posedge rclk);
   default input #1step output #1;
   input reset, rd_en, underflow, rd_data, empty;
endclocking
//Modports for driver and monitor respectively
modport DRV(clocking drv_cb);
modport MON(clocking mon_cb);
endinterface
