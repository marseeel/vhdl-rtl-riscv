architecture tle of cpu is

	use WORK.cpu_defs_pack.all;
	use WORK.reg_defs_pack.all;

	signal main_clock : bit;

--	cpu <-> mem signals
	signal cm_pc_addr    : RegDataType;
	signal cm_instr_in   : InstrType;
	signal cm_mem_addr   : AddrType;
	signal cm_data_w     : BusDataType;
	signal cm_w_en       : bit;
	signal cm_data_r     : BusDataType;


begin 
	clock: entity WORK.main_clk(func) port map(
		clk => main_clock );

end tle;
