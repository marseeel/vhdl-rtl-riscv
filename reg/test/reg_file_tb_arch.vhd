library IEEE;
use IEEE.numeric_bit.all;

architecture tb of reg_file_tb is

	use WORK.cpu_defs_pack.all;

	signal clock_signal : bit;

begin
	clock : entity WORK.main_clk(rtl) port map(clock_signal);
	uut   : entity WORK.reg_file(rtl) port map(rd1_data, rd1_addr, wr, wr_data, wr_addr, rd2_data, wr_addr, rd2_data, rd2_addr, clock_signal);

end tb;
