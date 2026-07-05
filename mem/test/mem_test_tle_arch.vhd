architecture tle of mem_test_tle is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

	signal mode			: MemModeType;
	signal w_en			: bit;
	signal addr	  	: BusDataType;
	signal data_in  : BusDataType;
	signal data_out : BusDataType;

begin

	eut: entity WORK.mem(func) port map(
		mode 		 => mode,
		w_en     => w_en,
		addr 		 => addr,
		data_in  => data_in,
		data_out => data_out );

	tb: entity WORK.mem_tb(tb) port map(
		mode 		 => mode,
		w_en     => w_en,
		addr 		 => addr,
		data_in  => data_in,
		data_out => data_out );

end tle;
