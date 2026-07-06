architecture tle of cpu_test_tle is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

	signal to_cpu_data_in 	  : BusDataType;
	signal from_cpu_data_out  : BusDataType;
	signal from_cpu_mem_mode  : MemModeType;
	signal from_cpu_w_enable  : bit;
	signal from_cpu_mem_addr  : BusDataType;
	signal from_cpu_is_halted : bit;
	signal to_cpu_reset				: bit;
	signal to_cpu_main_clock  : bit;

begin
	primary_clock: entity WORK.main_clk(func) port map(
		clk   => to_cpu_main_clock,
		reset => to_cpu_reset,
		halt  => from_cpu_is_halted );

	memory: entity WORK.mem(func) port map(
		mode		  => from_cpu_mem_mode,
		w_en		  => from_cpu_w_enable,
		addr		  => from_cpu_mem_addr,
		data_in   => from_cpu_data_out,
		data_out  => to_cpu_data_in,
		is_halted => from_cpu_is_halted );

	riscv_core: entity WORK.cpu(rtl) port map(
		cpu_data_in    => to_cpu_data_in,
		cpu_data_out   => from_cpu_data_out,
		cpu_mem_mode   => from_cpu_mem_mode,
		cpu_w_enable   => from_cpu_w_enable,
		cpu_mem_addr   => from_cpu_mem_addr,
		cpu_reset      => to_cpu_reset,
		cpu_is_halted  => from_cpu_is_halted,
		cpu_main_clock => to_cpu_main_clock );

	test_bench: entity WORK.cpu_tb(tb) port map(
		reset			=> to_cpu_reset,
		is_halted => from_cpu_is_halted );
end tle;
		
