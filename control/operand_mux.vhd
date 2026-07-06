use WORK.cpu_defs_pack.all;
use WORK.ctrl_defs_pack.all;

entity operand_mux is
	port (
		reg_data1    : in  RegDataType;
		reg_data2    : in  RegDataType;
		immediate    : in  RegDataType;
		pc           : in  RegDataType;
		pc_ctrl_imm  : in  RegDataType;
		
		sel_alu_a    : in  AluASelType;
		sel_alu_b    : in  AluBSelType;
		
		alu_a        : out RegDataType;
		alu_b        : out RegDataType
	);
end operand_mux;
