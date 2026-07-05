use WORK.cpu_defs_pack.all;
use WORK.reg_defs_pack.all;

entity wr_mux is
	port(
		select_output : in  WrMuxSelectorType;
		pc_in       	: in  RegDataType;
		mem_in				: in  RegDataType;
		alu_in			  : in  RegDataType;
		enable			  : in  bit;
		wr_out			  : out RegDataType );
end wr_mux;
		
