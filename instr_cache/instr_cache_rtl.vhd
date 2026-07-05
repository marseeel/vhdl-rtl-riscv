architecture rtl of instr_cache is

	use WORK.cpu_defs_pack.all;

begin
	process(clk)
	begin
		if clk = '1' and clk'event then
			instr_out <= instr_in;
		end if;
	end process;
end rtl;
