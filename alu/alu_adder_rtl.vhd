library IEEE;
use WORK.cpu_defs_pack.all;

architecture rtl of alu_adder is

use WORK.rtl_components.all;
	signal a_and_b, a_xor_b, abc, c, b_sub, d_out_temp : bit_vector(width-1 downto 0);
	signal any_bit_one								   : bit;
	signal or_tree                                     : bit_vector(width-1 downto 0);

begin

g1: for i in 0 to width - 1 generate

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
	
	c_out <= c(width - 1);
	
	n_out <= d_out_temp(width - 1);
	
	d_out <= d_out_temp;
	
	x4: xor2 port map (c(width - 1), c(width - 2), o_out);
	
	-- Structural OR-reduction tree to support generic widths
	or_tree(0) <= d_out_temp(0);
	g_or: for i in 1 to width - 1 generate
		o_inst: or2 port map (or_tree(i-1), d_out_temp(i), or_tree(i));
	end generate;
	any_bit_one <= or_tree(width - 1);
	
	zero_inv: not1 port map (a => any_bit_one, y => z_out);

end architecture rtl;
