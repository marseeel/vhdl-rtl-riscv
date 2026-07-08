architecture rtl of mem_mux is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

begin
	process(pmem_enable, dmem_enable, pmem_addr_in, dmem_addr_in, dmem_data_in, dmem_mode_in, dmem_wr_en)
	begin
		if pmem_enable = '1' then
			mem_addr_out <= pmem_addr_in;
			mem_data_out <= Null32BitVector;
			mem_mode_out <= ReadW;
			mem_w_enable <= '0';
		elsif dmem_enable = '1' then
			mem_addr_out <= dmem_addr_in;
			mem_data_out <= dmem_data_in;
			mem_mode_out <= dmem_mode_in;
			mem_w_enable <= dmem_wr_en;
		else
			mem_addr_out <= Null32BitVector;
			mem_data_out <= Null32BitVector;
			mem_mode_out <= Invalid; -- ???
			mem_w_enable <= '0';
		end if;
	end process;
end rtl;
