architecture rtl of reg is

--	use WORK.d_flipflop.all;
	use WORK.cpu_defs_pack.all;	
	
begin
	process (rst, clk)
	begin
		if rst = '0' then
			q_out <= "0000_0000_0000_0000_0000_0000_0000_0000";
		elsif clk = '1' and clk'event then
			if enable = '1' then
				q_out <= d_in;
			end if;
		end if;
	end process;
end rtl;
