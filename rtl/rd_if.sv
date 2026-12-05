//interface for read agent
interface rd_if;
//signals list for read agent
input logic rclk;
input logic reset;
logic rd_en;
logic underflow;
logic[7:0] rd_data;
//Clocking block for driver
clocking drv(@posedge rclk);
   input #0 output #0;
   output rd_en;
endclocking
//clocking block for monitor
clocking mon(@posedge rclk)
   input #0 output #0;
   input reset, rd_en, underflow, rd_data;
endclocking
//Modports for driver and monitor respectively
modport DRV(clocking drv);
modport MON(clocking mon);
endinterface
