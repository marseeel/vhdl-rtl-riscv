architecture rtl of clk is
begin
	process
	begin
		for i in 0 to 1000000 loop
			-- 1 million of clock cycles
			clk <= '1';
			wait for 1 us;
			clk <= '0';
			wait for 1 us;
		end loop;
	end process;
end rtl;			
