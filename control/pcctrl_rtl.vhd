architecture rtl of pcctrl is
	use WORK.cpu_defs_pack.all;

	signal pc_reg         : RegDataType := Null32BitVector;
	signal branch_bit_reg : bit := '0';

begin

	-- PC Register and Branch Bit Register (CMP Result)
	process(clk)
	begin
		if clk = '1' and clk'event then
			if write_pc = '1' then
				pc_reg <= alu_result;
			end if;
			
			if write_branch = '1' then
				branch_bit_reg <= alu_branch_cond;
			end if;
		end if;
	end process;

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
