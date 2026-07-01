library IEEE;
use WORK.cpu_defs_pack.all;

entity Adder is
	port (
		a                          : in  RegDataType;
		b                          : in  RegDataType;
		c_in                       : in  bit;
		d_out                      : out RegDataType;
		c_out, n_out, o_out, z_out : out bit
	);

end entity Adder;

architecture rtl of Adder is

use WORK.rtl_components.all;
signal a_and_b, a_xor_b, abc, c, b_sub: RegDataType;
signal d_out_temp : RegDataType;
signal any_bit_one : bit;

begin
g1: for i in 0 to RegDataSize - 1 generate

	x1: xor2 port map(b(i), c_in, b_sub(i));

	a1: and2 port map(a(i), b_sub(i), a_and_b(i));
	x2: xor2 port map(a(i), b_sub(i), a_xor_b(i));

	g2: if i = 0 generate
		a2: and2 port map(c_in, a_xor_b(i), abc(i));
		x3: xor2 port map(c_in, a_xor_b(i), d_out_temp(i));
	end generate;

	g3: if i /= 0 generate
		a2: and2 port map(c(i-1), a_xor_b(i), abc(i));
		x3: xor2 port map(c(i-1), a_xor_b(i), d_out_temp(i));
	end generate;

	o1: or2 port map(a_and_b(i), abc(i), c(i));

	end generate;

	c_out <= c(RegDataSize - 1);

	n_out <= d_out_temp(RegDataSize - 1);

	d_out <= d_out_temp;

	x4: xor2 port map (c(RegDataSize - 1), c(RegDataSize - 2), o_out);

	o2: or32 port map (d_in => d_out_temp, d_out => any_bit_one);

	zero_inv: not1 port map (a => any_bit_one, y => z_out);

end architecture rtl;
