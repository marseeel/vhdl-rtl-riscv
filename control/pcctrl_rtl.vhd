use WORK.cpu_defs_pack.all;

architecture rtl of pcctrl is

	signal pc_reg             : RegDataType;
	signal pc_reg_in          : RegDataType;
	
	signal pc_add_b           : bit_vector(15 downto 0);
	signal pc_internal_add_16 : bit_vector(15 downto 0);
	signal pc_internal_add    : RegDataType;
	
	signal pc_write_enable    : bit;

begin

	pc_write_enable <= write_pc or write_branch;

	pc_add_b <= immediate(15 downto 0) when (write_branch = '1' and sel_pc_alu = '0' and alu_branch_cond = '1') else "0000000000000100";

	pc_adder_inst: entity WORK.alu_adder(rtl)
		generic map (
			width => 16
		)
		port map (
			a      => pc_reg(15 downto 0),
			b      => pc_add_b,
			c_in   => '0',
			d_out  => pc_internal_add_16,
			c_out  => open,
			n_out  => open,
			o_out  => open,
			z_out  => open
		);

	pc_internal_add <= (31 downto 16 => '0') & pc_internal_add_16;

	-- select next PC source:
	-- 1-> ALU output (for rs1 + Imm in JALR)
	-- 0 -> Internal adder output (PC + 4 or PC + Imm)
	pc_reg_in <= alu_result when sel_pc_alu = '1' else pc_internal_add;

	-- PC Register using the global 32-bit register component
	pc_register_inst: entity WORK.reg(rtl) port map(
		d_in   => pc_reg_in,
		clk    => clk,
		rst    => reset,
		enable => pc_write_enable,
		q_out  => pc_reg
	);

	pc_out    <= pc_reg;
	pc_imm    <= pc_internal_add;

end rtl;


