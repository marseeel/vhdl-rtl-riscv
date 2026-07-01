architecture tle of cpu is

	use WORK.cpu_defs_pack.all;
	use WORK.reg_defs_pack.all;
	use WORK.alu_defs_pack.all;

	signal main_clock : bit;

--	cpu <-> mem signals
--	for some reason pmem and dmem have split signals on slides 
--	no idea if this is actually necessary to do though
--	here all of them are defined but only cm_data_* are used in entity port map below
	signal cm_pc_addr    : RegDataType;
	signal cm_instr_in   : InstrType;
	signal cm_mem_addr   : AddrType;
	signal cm_data_w     : BusDataType;
	signal cm_w_en       : bit;
	signal cm_data_r     : BusDataType;

--	alu signals
	signal alu_out       : RegDataType;
	signal alu_a_in			 : RegDataType;
	signal alu_b_in   	 : RegDataType;
	signal alu_func			 : AluFuncType;

--  register file signals
	signal wr_mux_sel    : WrMuxSelectorType;
	signal wr_mux_pc     : RegDataType;
--	signal wr_mux_mem    : RegDataType; cm_data_r  mem <=> wr mux
--	signal wr_mux_alu    : RegDataType; alu_out    alu <=> wr mux
--	signal wr_mux_enable : bit; reg_wr   wr mux is active only when we need to write to registers anyways???
	signal wr_mux_out		 : RegDataType;

	signal reg_rd1_d     : RegDataType;
	signal reg_rd1_a		 : RegAddrType;
	signal reg_wr				 : bit;
--	signal reg_wr_d      : RegDataType; wr_mux_out    wr mux <=> reg file
	signal reg_wr_a      : RegAddrType;
	signal reg_rd2_d     : RegDataType;
	signal reg_rd2_a     : RegAddrType;

begin 
	clock: entity WORK.main_clk(func) port map(
		clk => main_clock );

--	???
	memory: entity WORK.mem(func) port map(
		w_en		 => cm_w_en,
		addr		 => cm_mem_addr,
		data_in  => cm_data_w,
		data_out => cm_data_r );

	main_alu: entity WORK.alu(func) port map(
		a			 => alu_a_in,
		b      => alu_b_in,
		func   => alu_func,
		result => alu_out );

	wr_multiplexer: entity WORK.wr_mux(rtl) port map(
		select_output => wr_mux_sel,
		pc_in					=> wr_mux_pc, -- to be changed when pcctrl is written
		mem_in        => cm_data_r,
		alu_in        => alu_out,
		enable        => reg_wr,  -- most likely???
		wr_out        => wr_mux_out );

	register_file: entity WORK.reg_file(rtl) port map(
		rd1_data => reg_rd1_d,
		rd1_addr => reg_rd1_a,
		wr       => reg_wr,
		wr_data  => wr_mux_out,
		wr_addr  => reg_wr_a,
		rd2_data => reg_rd2_d,
		rd2_addr => reg_rd2_a,
		clk      => main_clock );
		
end tle;
