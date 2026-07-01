library IEEE;
use WORK.cpu_defs_pack.all;

entity alu_logic is
	port (
		a         : in  RegDataType;
		b         : in  RegDataType;
		logic_and : out RegDataType;
		logic_xor : out RegDataType;
		logic_or  : out RegDataType
	);

end entity alu_logic;
