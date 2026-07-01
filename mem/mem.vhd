library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity mem is
  port(
    w_en      : in  bit;
    addr      : in  BusDataType;
    data_in   : in  BusDataType;
    data_out  : out BusDataType );
end mem;
