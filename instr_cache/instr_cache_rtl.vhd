architecture rtl of instr_cache is

	use WORK.cpu_defs_pack.all;

begin
	process(instr_in, clk)
	begin
		if clk = '1' then
			instr_out <= instr_in;
		end if;
	end process;
end rtl;
