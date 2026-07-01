library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity alu is
  port (
    a       : in  RegDataType;             
    b       : in  RegDataType;             
    func    : in  bit_vector(3 downto 0); 
    result  : out RegDataType 
  );
  
end entity alu;
