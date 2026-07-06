architecture rtl of mem_cache is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

begin
	process(mode_in, addr_in, wr_data_in, enable)
	begin
		if enable = '1' then
			mode_out <= mode_in;
			addr_out <= addr_in;
			wr_data_out <= wr_data_in;
		end if;
	end process;
end rtl;
