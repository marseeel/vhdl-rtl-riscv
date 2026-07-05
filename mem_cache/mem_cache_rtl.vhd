architecture rtl of mem_cache is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

begin
	process(enable)
	begin
		if enable = '1' and enable'event then
			mode_out <= mode_in;
			addr_out <= addr_in;
			wr_data_out <= wr_data_in;
		end if;
	end process;
end rtl;
