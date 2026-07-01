library IEEE;
use WORK.cpu_defs_pack.all;

entity alu_adder is
	port (
		a                          : in  RegDataType;
		b                          : in  RegDataType;
		c_in                       : in  bit;
		d_out                      : out RegDataType;
		c_out, n_out, o_out, z_out : out bit
	);

end entity alu_adder;
