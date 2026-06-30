architecture rtl of reg is

--	use WORK.d_flipflop.all;
	use WORK.cpu_defs_pack.all;	
	
begin
	f1: for i in 0 to RegDataSize-1 generate
		df1: entity WORK.reg_ff(rtl) port map(d_in(i), clk, rst, enable, q_out(i));
	end generate;
end rtl;
