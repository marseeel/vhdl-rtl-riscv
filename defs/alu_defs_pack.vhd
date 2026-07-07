package alu_defs_pack is

	subtype AluFuncType is bit_vector (3 downto 0);

	constant FuncAdd		: AluFuncType := "0000";
	constant FuncSub 		: AluFuncType := "0001";
	constant FuncAnd 		: AluFuncType := "0010";
	constant FuncOr 		: AluFuncType := "0011";
	constant FuncXor		: AluFuncType := "0100";
	constant FuncSll		: AluFuncType := "0101";
	constant FuncSrl		: AluFuncType := "0110";
	constant FuncSra		: AluFuncType := "0111";
	constant FuncCmpEq		: AluFuncType := "1000";
	constant FuncCmpNeq		: AluFuncType := "1001";
	constant FuncCmpLt		: AluFuncType := "1010";
	constant FuncCmpLtu		: AluFuncType := "1011";
	constant FuncCmpGe		: AluFuncType := "1100";
	constant FuncCmpGeu		: AluFuncType := "1101";

end alu_defs_pack;
