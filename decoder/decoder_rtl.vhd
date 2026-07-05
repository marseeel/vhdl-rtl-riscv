architecture rtl of instr_decoder is

	use WORK.cpu_defs_pack.all;
	use WORK.alu_defs_pack.all;
	use WORK.reg_defs_pack.all;

	constant OP_LUI    : OpCodeType := "0110111";
	constant OP_AUIPC  : OpCodeType := "0010111";
	constant OP_JAL    : OpCodeType := "1101111";
	constant OP_JALR   : OpCodeType := "1100111";
	constant OP_BRANCH : OpCodeType := "1100011";
	constant OP_LOAD   : OpCodeType := "0000011";
	constant OP_STORE  : OpCodeType := "0100011";
	constant OP_IMM    : OpCodeType := "0010011";
	constant OP_REG    : OpCodeType := "0110011";

	constant F3_ADD_SUB : bit_vector(2 downto 0) := "000";
	constant F3_SLL     : bit_vector(2 downto 0) := "001";
	constant F3_SLT     : bit_vector(2 downto 0) := "010";
	constant F3_SLTU    : bit_vector(2 downto 0) := "011";
	constant F3_XOR     : bit_vector(2 downto 0) := "100";
	constant F3_SRL_SRA : bit_vector(2 downto 0) := "101";
	constant F3_OR      : bit_vector(2 downto 0) := "110";
	constant F3_AND     : bit_vector(2 downto 0) := "111";

	constant F3_BEQ  : bit_vector(2 downto 0) := "000";
	constant F3_BNE  : bit_vector(2 downto 0) := "001";
	constant F3_BLT  : bit_vector(2 downto 0) := "100";
	constant F3_BGE  : bit_vector(2 downto 0) := "101";
	constant F3_BLTU : bit_vector(2 downto 0) := "110";
	constant F3_BGEU : bit_vector(2 downto 0) := "111";

	constant F3_LB  : bit_vector(2 downto 0) := "000";
	constant F3_LH  : bit_vector(2 downto 0) := "001";
	constant F3_LW  : bit_vector(2 downto 0) := "010";
	constant F3_LBU : bit_vector(2 downto 0) := "100";
	constant F3_LHU : bit_vector(2 downto 0) := "101";

	constant F3_SB : bit_vector(2 downto 0) := "000";
	constant F3_SH : bit_vector(2 downto 0) := "001";
	constant F3_SW : bit_vector(2 downto 0) := "010";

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
		mem_read     <= '0';
		mem_write    <= '0';
		mem_width    <= "10";
		mem_unsigned <= '0';
		branch       <= '0';
		jump         <= '0';
		alu_src_imm  <= '0';
		alu_a_sel    <= "00";
		wr_sel       <= NoOutput;
		alu_func     <= FuncAdd;
		imm          <= (others => '0');

		case op is

			when OP_REG =>
				reg_write <= '1';
				wr_sel    <= AluOutput;
				case f3 is
					when F3_ADD_SUB => if f7b5 = '1' then alu_func <= FuncSub; else alu_func <= FuncAdd; end if;
--					when F3_SLL     => alu_func <= FuncSll;
					when F3_SLT     => alu_func <= FuncCmpLt;
					when F3_SLTU    => alu_func <= FuncCmpLtu;
					when F3_XOR     => alu_func <= FuncXor;
--					when F3_SRL_SRA => if f7b5 = '1' then alu_func <= FuncSra; else alu_func <= FuncSrl; end if;
					when F3_OR      => alu_func <= FuncOr;
					when F3_AND     => alu_func <= FuncAnd;
					when others     => null;
				end case;

			when OP_IMM =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				alu_src_imm <= '1';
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
					when others => null;
				end case;

			when OP_LOAD =>
				reg_write   <= '1';
				mem_read    <= '1';
				wr_sel      <= MemOutput;
				alu_src_imm <= '1';
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 20);
				case f3 is
					when F3_LB  => mem_width <= "00"; mem_unsigned <= '0';
					when F3_LH  => mem_width <= "01"; mem_unsigned <= '0';
					when F3_LW  => mem_width <= "10"; mem_unsigned <= '0';
					when F3_LBU => mem_width <= "00"; mem_unsigned <= '1';
					when F3_LHU => mem_width <= "01"; mem_unsigned <= '1';
					when others => null;
				end case;

			when OP_STORE =>
				mem_write   <= '1';
				alu_src_imm <= '1';
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 25) & instr(11 downto 7);
				case f3 is
					when F3_SB => mem_width <= "00";
					when F3_SH => mem_width <= "01";
					when F3_SW => mem_width <= "10";
					when others => null;
				end case;

			when OP_BRANCH =>
				branch <= '1';
				imm <= (31 downto 12 => instr(31)) & instr(7) & instr(30 downto 25) & instr(11 downto 8) & '0';
				case f3 is
					when F3_BEQ  => alu_func <= FuncCmpEq;
					when F3_BNE  => alu_func <= FuncCmpNeq;
					when F3_BLT  => alu_func <= FuncCmpLt;
					when F3_BGE  => alu_func <= FuncCmpGe;
					when F3_BLTU => alu_func <= FuncCmpLtu;
					when F3_BGEU => alu_func <= FuncCmpGeu;
					when others  => null;
				end case;

			when OP_JAL =>
				reg_write <= '1';
				jump      <= '1';
				wr_sel    <= PcOutput;
				imm <= (31 downto 20 => instr(31)) & instr(19 downto 12) & instr(20) & instr(30 downto 21) & '0';

			when OP_JALR =>
				reg_write   <= '1';
				jump        <= '1';
				wr_sel      <= PcOutput;
				alu_src_imm <= '1';
				alu_func    <= FuncAdd;
				imm <= (31 downto 12 => instr(31)) & instr(31 downto 20);

			when OP_LUI =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				alu_a_sel   <= "01";
				alu_src_imm <= '1';
				alu_func    <= FuncAdd;
				imm <= instr(31 downto 12) & "000000000000";

			when OP_AUIPC =>
				reg_write   <= '1';
				wr_sel      <= AluOutput;
				alu_a_sel   <= "10";
				alu_src_imm <= '1';
				alu_func    <= FuncAdd;
				imm <= instr(31 downto 12) & "000000000000";

			when others =>
				null;

		end case;
	end process;

end architecture rtl;