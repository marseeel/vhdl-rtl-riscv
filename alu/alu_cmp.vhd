library IEEE;
use WORK.cpu_defs_pack.all;

entity alu_cmp is
	port (
		z_in    : in  bit; -- flags from Adder
		n_in    : in  bit;
		o_in    : in  bit;
		c_in    : in  bit;
		cmp_eq  : out RegDataType;
		cmp_neq : out RegDataType;
		cmp_lt  : out RegDataType;
		cmp_ltu : out RegDataType;
		cmp_ge  : out RegDataType;
		cmp_geu : out RegDataType
	);
end entity alu_cmp;
