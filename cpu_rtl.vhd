architecture rtl of cpu is

	use WORK.cpu_defs_pack.all;
	use WORK.reg_defs_pack.all;
	use WORK.alu_defs_pack.all;
	use WORK.mem_defs_pack.all;
	use WORK.ctrl_defs_pack.all;
	use WORK.rtl_components.all;

	signal cached_instr   : InstrType;

--	alu signals
	signal alu_out			: RegDataType;
	signal alu_a_in			: RegDataType;
	signal alu_b_in			: RegDataType;
	signal alu_func			: AluFuncType;
	signal alu_branch		: bit;

--  register file signals
	signal wr_mux_sel    : WrMuxSelectorType;
	signal wr_mux_pc     : RegDataType;
	signal wr_mux_out		 : RegDataType;

	signal reg_rd1_d     : RegDataType;
	signal reg_rd1_a		 : RegAddrType;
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
	signal ctrl_mem_store : BusDataType;
	
-- Decoder Signals
	signal cmd_immediate		: RegDataType;
	signal dec_alu_func     : AluFuncType;
	signal dec_operand_alu_a : AluASelType;
	signal dec_operand_alu_b : AluBSelType;
	signal dec_reg_write    : bit;
	signal dec_mem_read			: bit;
	signal dec_mem_write		: bit;
	signal dec_mem_mode			: MemModeType;
	signal dec_branch       : bit;
	signal dec_jump         : bit;
	signal dec_sel_pc_alu   : bit;
	signal dec_wr_sel       : WrMuxSelectorType;

-- fsm signals
	signal fsm_pmem_enable					   : bit;
	signal fsm_tmp_enable  						 : bit;
	signal fsm_dmem_enable					   : bit;
	signal fsm_register_file_wr_enable : bit;
	signal fsm_pc_ctrl					       : bit; --bit_vector(1 downto 0);

-- mem addr pmem/dmem mux signals
	signal mem_mux_dmem_addr_in : BusDataType;
	signal mem_mux_dmem_data_in : BusDataType;
	signal mem_mux_dmem_mode_in : MemModeType;
	signal mem_mux_dmem_wr_en   : bit;
	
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
		enable		  	=> fsm_register_file_wr_enable,
		wr_out		  	=> wr_mux_out );

	register_file: entity WORK.reg_file(rtl) port map(
		rd1_data => reg_rd1_d,
		rd1_addr => reg_rd1_a,
		wr       => fsm_register_file_wr_enable,
		wr_data  => wr_mux_out,
		wr_addr  => reg_wr_a,
 		rd2_data => reg_rd2_d,
		rd2_addr => reg_rd2_a,
		clk      => cpu_main_clock,
		reset    => cpu_reset );

	pc_control: entity WORK.pcctrl(rtl) port map(
		clk							=> cpu_main_clock,
		write_pc				=> fsm_pc_ctrl,--store_pc,
		write_branch		=> store_alu_branch, -- literally doesnt do anything at all
		sel_pc_alu      => dec_sel_pc_alu,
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
		sel_alu_a		=> dec_operand_alu_a,
		sel_alu_b		=> dec_operand_alu_b,
		alu_a				=> alu_a_in,
		alu_b				=> alu_b_in );

	decoder: entity WORK.instr_decoder(rtl) port map(
		instr        => cached_instr,
		rs1_addr     => reg_rd1_a,
		rs2_addr     => reg_rd2_a,
		rd_addr      => reg_wr_a,
		imm          => cmd_immediate,
		alu_func     => dec_alu_func,
		operand_ALU_a => dec_operand_alu_a,
		operand_ALU_b => dec_operand_alu_b,
		reg_write    => dec_reg_write,
		mem_read     => dec_mem_read,
		mem_write		 => dec_mem_write,
		mem_mode		 => dec_mem_mode,
		branch       => dec_branch,
		jump         => dec_jump,
		wr_sel       => dec_wr_sel,
		sel_pc_alu   => dec_sel_pc_alu,
		should_halt  => cpu_is_halted );

	fsm_control: entity WORK.fsm(rtl) port map(
		clk			  => cpu_main_clock,
		rst			  => cpu_reset,
		mem_read  => dec_mem_read,
		mem_write => dec_mem_write,
		reg_write => dec_reg_write,
		branch    => dec_branch,
		jump		  => dec_jump,
		alu_cond  => alu_branch, -- ?????
		pmem_en   => fsm_pmem_enable,
		tmp_en    => fsm_tmp_enable,
		dmem_en   => fsm_dmem_enable,
		rf_wr_en  => fsm_register_file_wr_enable,
		pc_ctrl   => fsm_pc_ctrl );

	instruction_cache: entity WORK.instr_cache(rtl) port map(
		instr_in  => cpu_data_in,
		instr_out => cached_instr,
		clk			  => fsm_pmem_enable );

	memory_cache: entity WORK.mem_cache(rtl) port map(
			mode_in		  => dec_mem_mode,
			addr_in		  => alu_out,
			wr_data_in  => reg_rd2_d,
			mode_out    => mem_mux_dmem_mode_in,
			addr_out	  => mem_mux_dmem_addr_in,
			wr_data_out => mem_mux_dmem_data_in,
			enable		  => fsm_tmp_enable );

	dmem_pmem_mux: entity WORK.mem_mux(rtl) port map(
		pmem_addr_in => curr_pc,
		dmem_addr_in => mem_mux_dmem_addr_in,
		dmem_data_in => mem_mux_dmem_data_in,
		dmem_mode_in => mem_mux_dmem_mode_in,
		dmem_wr_en   => dec_mem_write,
		pmem_enable  => fsm_pmem_enable,
		dmem_enable  => fsm_dmem_enable,
		mem_addr_out => cpu_mem_addr,
		mem_data_out => cpu_data_out,
		mem_mode_out => cpu_mem_mode,
		mem_w_enable => cpu_w_enable );
		
end rtl;
