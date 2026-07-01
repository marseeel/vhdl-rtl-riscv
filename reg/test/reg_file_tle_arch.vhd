architecture tle of reg_file_test_tle is

	use WORK.cpu_defs_pack.all;

	signal rd1_data : RegDataType;
	signal rd1_addr : RegAddrType;
	signal wr				: bit;
	signal wr_data  : RegDataType;
	signal wr_addr  : RegAddrType;
	signal rd2_data : RegDataType;
	signal rd2_addr : RegAddrType;
	signal m_clk    : bit; 

begin

	clock: entity WORK.main_clk(func) port map(
		clk => m_clk );

	uut: entity WORK.reg_file(rtl) port map(
		rd1_data => rd1_data,
		rd1_addr => rd1_addr,
		wr       => wr,
		wr_data  => wr_data,
		wr_addr  => wr_addr,
		rd2_data => rd2_data,
		rd2_addr => rd2_addr,
		clk      => m_clk );

	tb: entity WORK.reg_file_tb(tb) port map(
		rd1_data => rd1_data,
		rd1_addr => rd1_addr,
		wr       => wr,
		wr_data  => wr_data,
		wr_addr  => wr_addr,
		rd2_data => rd2_data,
		rd2_addr => rd2_addr,
		clk      => m_clk );

end tle;
