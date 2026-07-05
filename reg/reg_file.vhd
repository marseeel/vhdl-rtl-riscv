use WORK.cpu_defs_pack.all;

entity reg_file is
	port(
		rd1_data : out RegDataType;
		rd1_addr : in  RegAddrType;
		wr       : in  bit;
		wr_data  : in  RegDataType;
		wr_addr  : in  RegAddrType;
		rd2_data : out RegDataType;
		rd2_addr : in  RegAddrType;
		clk      : in  bit;
		reset    : in  bit );
end reg_file;
