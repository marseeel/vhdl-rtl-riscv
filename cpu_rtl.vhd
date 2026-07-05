architecture rtl of cpu is

	use WORK.cpu_defs_pack.all;
	use WORK.reg_defs_pack.all;
	use WORK.alu_defs_pack.all;
	use WORK.mem_defs_pack.all;

--	signal cpu_main_clock : bit;

--	cpu <-> mem signals
--	for some reason pmem and dmem have split signals on slides 
--	no idea if this is actually necessary to do though
--	here all of them are defined but only cm_data_* are used in entity port map below
	signal cm_pc_addr    : RegDataType;
	signal cm_instr_in   : InstrType;
--	signal cpu_mem_addr   : AddrType;
	signal cm_data_w     : BusDataType;
--	signal cpu_mem_mode       : bit;
--	signal cpu_data_in     : BusDataType;

--	alu signals
	signal alu_out			: RegDataType;
	signal alu_a_in			: RegDataType;
	signal alu_b_in			: RegDataType;
	signal alu_func			: AluFuncType;
	signal alu_branch		: bit;

--  register file signals
	signal wr_mux_sel    : WrMuxSelectorType;
	signal wr_mux_pc     : RegDataType;
--	signal wr_mux_mem    : RegDataType; cpu_data_in  mem <=> wr mux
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
	

-- pc Control signals
	signal store_pc					: bit;
	signal store_alu_branch	: bit;
	signal curr_pc					: RegDataType;
	signal branch_imm				: RegDataType;
	signal prog_mem_addr		: AddrType;
	
-- Operand MUX signals
	signal ctrl_sel_alu_a   : bit_vector(1 downto 0) := "00";
	signal ctrl_sel_alu_b   : bit_vector(1 downto 0) := "00";
	signal ctrl_sel_mem     : bit := '0';
	
-- Decoder Signals
	signal cmd_immediate		: RegDataType;
	signal dec_alu_func     : AluFuncType;
	signal dec_alu_src_imm  : bit;
	signal dec_alu_a_sel    : bit_vector(1 downto 0);
	signal dec_reg_write    : bit;
	signal dec_mem_read     : bit;
	signal dec_mem_write    : bit;
	signal dec_mem_width    : bit_vector(1 downto 0);
	signal dec_mem_unsigned : bit;
	signal dec_branch       : bit;
	signal dec_jump         : bit;
	signal dec_wr_sel       : WrMuxSelectorType;

	signal dummy : MemModeType;
	signal dummy1 : BusDataType;

begin 

	main_alu: entity WORK.alu(rtl) port map(
		a						=> alu_a_in,
		b     			=> alu_b_in,
		func  			=> alu_func,
		result 			=> alu_out,
		branch_cond => alu_branch );

	wr_multiplexer: entity WORK.wr_mux(rtl) port map(
		select_output	=> dec_wr_sel,
		pc_in		    	=> curr_pc,
		mem_in		  	=> cpu_data_in,
		alu_in		  	=> alu_out,
		enable		  	=> reg_wr,  -- most likely???
		wr_out		  	=> wr_mux_out );

	register_file: entity WORK.reg_file(rtl) port map(
		rd1_data => reg_rd1_d,
		rd1_addr => reg_rd1_a,
		wr       => reg_wr,
		wr_data  => wr_mux_out,
		wr_addr  => reg_wr_a,
		rd2_data => reg_rd2_d,
		rd2_addr => reg_rd2_a,
		clk      => cpu_main_clock,
		reset    => cpu_reset );

	pc_control: entity WORK.pcctrl(rtl) port map(
		clk							=> cpu_main_clock,
		write_pc				=> store_pc,
		write_branch		=> store_alu_branch,
		alu_branch_cond	=> alu_branch,
		alu_result			=> alu_out,
		immediate				=> cmd_immediate,
		pc_out					=> curr_pc,
		pc_imm					=> branch_imm,
		pmem_addr				=> prog_mem_addr,
		reset 					=> cpu_reset );

	operand_control: entity WORK.operand_mux(rtl) port map(
		reg_data1		=> reg_rd1_d,
		reg_data2		=> reg_rd2_d,
		immediate		=> cmd_immediate,
		pc					=> curr_pc,
		pc_ctrl_imm	=> branch_imm,
		sel_alu_a		=> ctrl_sel_alu_a,
		sel_alu_b		=> ctrl_sel_alu_b,
		sel_mem			=> ctrl_sel_mem,
		alu_a				=> alu_a_in,
		alu_b				=> alu_b_in,
		mem_store		=> cm_data_w );

	decoder: entity WORK.instr_decoder(rtl) port map(
		instr        => cm_instr_in,
		rs1_addr     => reg_rd1_a,
		rs2_addr     => reg_rd2_a,
		rd_addr      => reg_wr_a,
		imm          => cmd_immediate,
		alu_func     => dec_alu_func,
		alu_src_imm  => dec_alu_src_imm,
		alu_a_sel    => dec_alu_a_sel,
		reg_write    => dec_reg_write,
		mem_read     => dec_mem_read,
		mem_write    => dec_mem_write,
		mem_width    => dec_mem_width,
		mem_unsigned => dec_mem_unsigned,
		branch       => dec_branch,
		jump         => dec_jump,
		wr_sel       => dec_wr_sel );

	instruction_cache: entity WORK.instr_cache(rtl) port map(
		instr_in  => cpu_data_in,
		instr_out => cm_instr_in,
		clk			  => cpu_main_clock );

	memory_cache: entity WORK.mem_cache(rtl) port map(
			mode_in		  => dummy,
			addr_in		  => alu_out,
			wr_data_in  => dummy1,
			mode_out    => cpu_mem_mode,
			addr_out	  => cpu_mem_addr,
			wr_data_out => cpu_data_out,
			enable		  => cpu_main_clock );
end rtl;
