use WORK.cpu_defs_pack.all;

entity instr_cache is
	port(
		instr_in  : in  InstrType;
		instr_out : out InstrType;
		clk				: in  bit );
end instr_cache; 
