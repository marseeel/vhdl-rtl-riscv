library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity alu_controller is
  port (
    clk     : in  bit;
    reset   : in  bit;
    in_A    : in  RegDataType;
    in_B    : in  RegDataType;
    in_op   : in  bit_vector(3 downto 0);
    out_res : out RegDataType
  );
end entity alu_controller;
