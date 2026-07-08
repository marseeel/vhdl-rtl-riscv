use WORK.cpu_defs_pack.all;

entity pcctrl is
	port (
		clk             : in  bit;
		write_enable    : in  bit;
		branch 			: in  bit;
		
		sel_pc_alu		: in bit;
		
		alu_branch_cond : in  bit;
		alu_result      : in  RegDataType;
		immediate       : in  RegDataType;
				
		pc_out          : out RegDataType;
		pc_imm          : out RegDataType;
		reset			: in  bit
	);
end pcctrl;
