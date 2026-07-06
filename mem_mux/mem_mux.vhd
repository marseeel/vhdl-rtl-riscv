use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

entity mem_mux is
	port(
		pmem_addr_in : in  BusDataType;
--		pmem_data_in : BusDataType;
		dmem_addr_in : in  BusDataType;
		dmem_data_in : in  BusDataType;
		dmem_mode_in : in  MemModeType;
		dmem_wr_en	 : in  bit;
		pmem_enable  : in  bit;
		dmem_enable  : in  bit;
		mem_addr_out : out BusDataType;
		mem_data_out : out BusDataType;
		mem_mode_out : out BusDataType;
		mem_w_enable : out bit );
end mem_mux;
