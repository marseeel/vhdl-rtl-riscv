use WORK.cpu_defs_pack.all;

entity reg_file_tb is
	port(
		rd1_data : in  RegDataType;
		rd1_addr : out RegAddrType;
		wr       : out bit;
		wr_data  : out RegDataType;
		wr_addr  : out RegAddrType;
		rd2_data : in  RegDataType;
		rd2_addr : out RegAddrType;
		clk      : in bit; );
end reg_file_tb; 
