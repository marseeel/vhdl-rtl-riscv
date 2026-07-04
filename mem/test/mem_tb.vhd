library IEEE;
use IEEE.numeric_bit.all;

use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity mem_tb is
  port(
    mode      : out MemModeType;
    w_en			: out bit;
    addr      : out BusDataType;
    data_in   : out BusDataType;
    data_out  : in  BusDataType );
end mem_tb;
