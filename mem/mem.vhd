library IEEE;
use IEEE.numeric_bit.all;

use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity mem is
  port(
    mode      : in  MemModeType;
		w_en			: in  bit;
    addr      : in  BusDataType;
    data_in   : in  BusDataType;
    data_out  : out BusDataType;
    is_halted : in  bit );
end mem;
