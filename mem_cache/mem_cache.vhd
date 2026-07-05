use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity mem_cache is
	port(
		mode_in			: in  MemModeType; 
		addr_in			: in  BusDataType;
		wr_data_in  : in  BusDataType;
		mode_out		: out MemModeType;
		addr_out		: out BusDataType;
		wr_data_out : out BusDataType;
		enable      : in  bit );
end mem_cache;
