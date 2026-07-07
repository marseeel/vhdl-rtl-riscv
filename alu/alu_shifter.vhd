library IEEE;
use WORK.cpu_defs_pack.all;

entity alu_shifter is
    port (
        shift_in               : in  RegDataType;
        shamt                  : in  bit_vector(4 downto 0);
        logical_left_shift     : out RegDataType;
        logical_right_shift    : out RegDataType;
        arithmetic_right_shift : out RegDataType
    );
end entity alu_shifter;
