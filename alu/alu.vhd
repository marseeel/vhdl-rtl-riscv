library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;
use WORK.alu_defs_pack.all;

entity alu is
  port (
    a             : in  RegDataType;             
    b             : in  RegDataType;             
    func          : in  AluFuncType; 
    result        : out RegDataType;
    branch_cond   : out bit
  );
end entity alu;