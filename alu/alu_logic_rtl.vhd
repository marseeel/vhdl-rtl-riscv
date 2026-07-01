library IEEE;
use WORK.cpu_defs_pack.all;

architecture rtl of alu_logic is

	use WORK.rtl_components.all;

begin
	g1: for i in 0 to RegDataSize - 1 generate

		a1: and2 port map(a(i), b(i), logic_and(i));
		x1: xor2 port map(a(i), b(i), logic_xor(i));
		o1: or2 port map(a(i), b(i), logic_or(i));

	end generate;

end architecture rtl;
