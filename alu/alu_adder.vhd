library IEEE;
use WORK.cpu_defs_pack.all;

entity alu_adder is
	generic (
		width : integer := 32
	);
	port (
		a                          : in  bit_vector(width-1 downto 0);
		b                          : in  bit_vector(width-1 downto 0);
		c_in                       : in  bit;
		d_out                      : out bit_vector(width-1 downto 0);
		c_out, n_out, o_out, z_out : out bit
	);
end entity alu_adder;
