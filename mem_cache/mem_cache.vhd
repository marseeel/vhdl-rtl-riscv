use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity mem_cache is
	port(
		mode_in			: in  
		addr_in			: in 
		wr_data_in  : in 
		mode_out		: out 
		addr_out		: out 
		wr_data_out : out 
		enable      : in );
end mem_cache;
