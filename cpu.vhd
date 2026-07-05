use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity cpu is
	port(
		cpu_data_in 	 : in  BusDataType;
		cpu_data_out	 : out BusDataType;
		cpu_mem_mode	 : out MemModeType;
		cpu_mem_addr	 : out BusDataType;
		cpu_main_clock : in  bit );

end cpu;
		
