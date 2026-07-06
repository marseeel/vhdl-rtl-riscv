architecture rtl of instr_decoder is

	use WORK.cpu_defs_pack.all;
	use WORK.alu_defs_pack.all;
	use WORK.reg_defs_pack.all;
	use WORK.ctrl_defs_pack.all;
	use WORK.decoder_defs_pack.all;

begin

	process(instr)
		variable op   : OpCodeType;
		variable f3   : bit_vector(2 downto 0);
		variable f7b5 : bit;
	begin
		op   := instr(6 downto 0);
		f3   := instr(14 downto 12);
		f7b5 := instr(30);

		rs1_addr <= instr(19 downto 15);
		rs2_addr <= instr(24 downto 20);
		rd_addr  <= instr(11 downto 7);

		reg_write    <= '0';
		mem_read		 <= '0';
		mem_write    <= '0';
		mem_mode		 <= Invalid;
		--mem_unsigned <= '0';
		branch       <= '0';
		jump         <= '0';
		sel_pc_alu   <= '0';
		
		operand_ALU_a <= AluASelReg1;
		operand_ALU_b <= AluBSelReg2;
		
		wr_sel       <= NoOutput;
		alu_func     <= FuncAdd;
		imm          <= (others => '0');
		should_halt  <= '0';

		case op is

			when OP_REG =>
				reg_write <= '1';
				wr_sel    <= AluOutput;
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelReg2;
				case f3 is
					when F3_ADD_SUB => if f7b5 = '1' then alu_func <= FuncSub; else alu_func <= FuncAdd; end if;
--					when F3_SLL     => alu_func <= FuncSll;
					when F3_SLT     => alu_func <= FuncCmpLt;
					when F3_SLTU    => alu_func <= FuncCmpLtu;
					when F3_XOR     => alu_func <= FuncXor;
--					when F3_SRL_SRA => if f7b5 = '1' then alu_func <= FuncSra; else alu_func <= FuncSrl; end if;
					when F3_OR      => alu_func <= FuncOr;
					when F3_AND     => alu_func <= FuncAnd;
					when others     => should_halt <= '1';
				end case;

			when OP_IMM =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelImm;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 20);
				case f3 is
					when F3_ADD_SUB => alu_func <= FuncAdd;
					when F3_SLT     => alu_func <= FuncCmpLt;
					when F3_SLTU    => alu_func <= FuncCmpLtu;
					when F3_XOR     => alu_func <= FuncXor;
					when F3_OR      => alu_func <= FuncOr;
					when F3_AND     => alu_func <= FuncAnd;
--					when F3_SLL     =>
--						alu_func <= FuncSll;
--						imm <= (31 downto 5 => '0') & instr(24 downto 20);
--					when F3_SRL_SRA =>
--						if f7b5 = '1' then alu_func <= FuncSra; else alu_func <= FuncSrl; end if;
--						imm <= (31 downto 5 => '0') & instr(24 downto 20);
					when others => should_halt <= '1';
				end case;

			when OP_LOAD =>
				reg_write   <= '1';
				mem_read    <= '1';
				wr_sel      <= MemOutput;
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelImm;
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 20);
				case f3 is
					when F3_LB  => mem_mode <= ReadB;
					when F3_LH  => mem_mode <= ReadH;
					when F3_LW  => mem_mode <= ReadW;
					when F3_LBU => mem_mode <= ReadBU;
					when F3_LHU => mem_mode <= ReadHU;
					when others => should_halt <= '1';
				end case;

			when OP_STORE =>
				mem_write   <= '1';
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelImm;
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 25) & instr(11 downto 7);
				case f3 is
					when F3_SB => mem_mode <= WriteB;
					when F3_SH => mem_mode <= WriteH;
					when F3_SW => mem_mode <= WriteW;
					when others => should_halt <= '1';
				end case;

			when OP_BRANCH =>
				branch <= '1';
				imm <= (31 downto 12 => instr(31)) & instr(7) & instr(30 downto 25) & instr(11 downto 8) & '0';
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelReg2;
				case f3 is
					when F3_BEQ  => alu_func <= FuncCmpEq;
					when F3_BNE  => alu_func <= FuncCmpNeq;
					when F3_BLT  => alu_func <= FuncCmpLt;
					when F3_BGE  => alu_func <= FuncCmpGe;
					when F3_BLTU => alu_func <= FuncCmpLtu;
					when F3_BGEU => alu_func <= FuncCmpGeu;
					when others  => should_halt <= '1';
				end case;

			when OP_JAL =>
				reg_write <= '1';
				jump      <= '1';
				sel_pc_alu <= '1';
				operand_ALU_a <= AluASelPC;
				operand_ALU_b <= AluBSelImm;
				wr_sel    <= PcOutput;
				imm <= (31 downto 20 => instr(31)) & instr(19 downto 12) & instr(20) & instr(30 downto 21) & '0';

			when OP_JALR =>
				reg_write   <= '1';
				jump        <= '1';
				sel_pc_alu  <= '1';
				operand_ALU_a <= AluASelReg1;
				operand_ALU_b <= AluBSelImm;
				wr_sel      <= PcOutput;
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 20);

			when OP_LUI =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				operand_ALU_a <= AluASelZero;
				operand_ALU_b <= AluBSelImm;
				alu_func    <= FuncAdd;
				imm <= instr(31 downto 12) & "000000000000";

			when OP_AUIPC =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				operand_ALU_a <= AluASelPC;
				operand_ALU_b <= AluBSelImm;
				alu_func    <= FuncAdd;
				imm <= instr(31 downto 12) & "000000000000";

			when others =>
				should_halt <= '1';

		end case;
	end process;

end architecture rtl;
