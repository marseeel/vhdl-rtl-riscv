architecture rtl of d_flipflop is
begin
	process(clk)
	begin
		if clk = '1' and clk`event then
			if rst = '0' then
				q <= '0';
			else
				q <= d;
			end if;
		end if;
	end process;
end rtl;
