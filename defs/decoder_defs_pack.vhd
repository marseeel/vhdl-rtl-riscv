package decoder_defs_pack is

	use WORK.cpu_defs_pack.all;

	constant OP_LUI    : OpCodeType := "0110111";
	constant OP_AUIPC  : OpCodeType := "0010111";
	constant OP_JAL    : OpCodeType := "1101111";
	constant OP_JALR   : OpCodeType := "1100111";
	constant OP_BRANCH : OpCodeType := "1100011";
	constant OP_LOAD   : OpCodeType := "0000011";
	constant OP_STORE  : OpCodeType := "0100011";
	constant OP_IMM    : OpCodeType := "0010011";
	constant OP_REG    : OpCodeType := "0110011";

	subtype Func3Type is bit_vector(2 downto 0);

	constant F3_ADD_SUB : Func3Type := "000";
	constant F3_SLL     : Func3Type := "001";
	constant F3_SLT     : Func3Type := "010";
	constant F3_SLTU    : Func3Type := "011";
	constant F3_XOR     : Func3Type := "100";
	constant F3_SRL_SRA : Func3Type := "101";
	constant F3_OR      : Func3Type := "110";
	constant F3_AND     : Func3Type := "111";

	constant F3_BEQ  : Func3Type := "000";
	constant F3_BNE  : Func3Type := "001";
	constant F3_BLT  : Func3Type := "100";
	constant F3_BGE  : Func3Type := "101";
	constant F3_BLTU : Func3Type := "110";
	constant F3_BGEU : Func3Type := "111";

	constant F3_LB  : Func3Type := "000";
	constant F3_LH  : Func3Type := "001";
	constant F3_LW  : Func3Type := "010";
	constant F3_LBU : Func3Type := "100";
	constant F3_LHU : Func3Type := "101";

	constant F3_SB : Func3Type := "000";
	constant F3_SH : Func3Type := "001";
	constant F3_SW : Func3Type := "010";

	subtype AluSelType is bit_vector(1 downto 0);

	constant RegDataSel : AluSelType := "00";
	constant PcSel			: AluSelType := "01";
	constant ImmSel			: AluSelType := "10";

end decoder_defs_pack;
