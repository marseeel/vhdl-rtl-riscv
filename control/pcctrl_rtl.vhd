architecture rtl of pcctrl is
	use WORK.cpu_defs_pack.all;

	signal pc_reg         : RegDataType;
	signal branch_bit_reg : bit;

begin

	-- PC Register using the 32 bit register component
	pc_register_inst: entity WORK.reg(rtl) port map(
		d_in   => alu_result,
		clk    => clk,
		rst    => reset,
		enable => write_pc,
		q_out  => pc_reg
	);

	-- Branch Condition Register using the 1 bit register component
	branch_register_inst: entity WORK.reg_1bit(rtl) port map(
		d_in   => alu_branch_cond,
		clk    => clk,
		rst    => '0',
		enable => write_branch,
		q_out  => branch_bit_reg
	);

	pc_out <= pc_reg;

	-- Choose between PC+4 and branch offset based on the stored branch bit
	process(branch_bit_reg, immediate)
	begin
		if branch_bit_reg = '1' then
			pc_imm <= immediate;
		else
			pc_imm <= "00000000000000000000000000000100";
		end if;
	end process;

	-- Maps the lower 16 bits of the PC register to the 16-bit memory address
	pmem_addr <= pc_reg(AddrSize-1 downto 0);

end rtl;
