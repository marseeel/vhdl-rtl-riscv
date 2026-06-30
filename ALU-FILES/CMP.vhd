library IEEE;
use WORK.cpu_defs_pack.all;

entity CMP is
	port (
		a       : in  RegDataType;
		b       : in  RegDataType;
		cmp_eq  : out RegDataType;
		cmp_neq : out RegDataType
	);
end entity CMP;

architecture rtl of CMP is
	use WORK.rtl_components.all;
	signal diff_bits : RegDataType;
	
	-- Signals for binary OR tree to reduce 32 bits to 1 bit
	signal lvl1 : bit_vector(15 downto 0);
	signal lvl2 : bit_vector(7 downto 0);
	signal lvl3 : bit_vector(3 downto 0);
	signal lvl4 : bit_vector(1 downto 0);
	signal any_diff  : bit;
	signal equal_bit : bit;
begin
	-- Bitwise XOR to find where bits differ
	g_xor: for i in 0 to RegDataSize - 1 generate
		xor_bit: xor2 port map(a => a(i), b => b(i), y => diff_bits(i));
	end generate;

	-- Binary OR Tree to combine the 32 diff_bits into a single bit
	g_lvl1: for i in 0 to 15 generate
		or_inst: or2 port map (diff_bits(2*i), diff_bits(2*i+1), lvl1(i));
	end generate;

	g_lvl2: for i in 0 to 7 generate
		or_inst: or2 port map (lvl1(2*i), lvl1(2*i+1), lvl2(i));
	end generate;

	g_lvl3: for i in 0 to 3 generate
		or_inst: or2 port map (lvl2(2*i), lvl2(2*i+1), lvl3(i));
	end generate;

	g_lvl4: for i in 0 to 1 generate
		or_inst: or2 port map (lvl3(2*i), lvl3(2*i+1), lvl4(i));
	end generate;

	or_final: or2 port map (lvl4(0), lvl4(1), any_diff);

	cmp_neq(0) <= any_diff;
	cmp_neq(RegDataSize - 1 downto 1) <= (others => '0');

	-- EQ is 'not any_diff'
	eq_inv: not1 port map (any_diff, equal_bit);
	cmp_eq(0) <= equal_bit;
	cmp_eq(RegDataSize - 1 downto 1) <= (others => '0');

end architecture rtl;
