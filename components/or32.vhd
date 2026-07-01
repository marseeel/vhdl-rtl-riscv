library IEEE;
use WORK.cpu_defs_pack.all;

entity or32 is
	port (
		d_in  : in  RegDataType;
		d_out : out bit
	);
end entity or32;

architecture rtl of or32 is
	use WORK.rtl_components.all;
	
	-- Signals for the 5-level binary OR tree to reduce 32 bits to 1 bit
	signal lvl1 : bit_vector(15 downto 0);
	signal lvl2 : bit_vector(7 downto 0);
	signal lvl3 : bit_vector(3 downto 0);
	signal lvl4 : bit_vector(1 downto 0);
begin
	-- Level 1: 32 inputs -> 16 outputs
	g_lvl1: for i in 0 to 15 generate
		or_inst: or2 port map (a => d_in(2*i), b => d_in(2*i+1), y => lvl1(i));
	end generate;

	-- Level 2: 16 inputs -> 8 outputs
	g_lvl2: for i in 0 to 7 generate
		or_inst: or2 port map (a => lvl1(2*i), b => lvl1(2*i+1), y => lvl2(i));
	end generate;

	-- Level 3: 8 inputs -> 4 outputs
	g_lvl3: for i in 0 to 3 generate
		or_inst: or2 port map (a => lvl2(2*i), b => lvl2(2*i+1), y => lvl3(i));
	end generate;

	-- Level 4: 4 inputs -> 2 outputs
	g_lvl4: for i in 0 to 1 generate
		or_inst: or2 port map (a => lvl3(2*i), b => lvl3(2*i+1), y => lvl4(i));
	end generate;

	-- Level 5: 2 inputs -> 1 output
	or_final: or2 port map (a => lvl4(0), b => lvl4(1), y => d_out);

end architecture rtl;
