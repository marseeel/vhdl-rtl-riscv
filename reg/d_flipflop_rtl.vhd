architecture rtl of d_flipflop is
begin
	process(clk)
	begin
		wait until clk = '1';
		if clk = '1' then
			if rst = '0' then
				q <= '0';
			else
				if enable = '1' then
					q <= d;
				end if;
			end if;
		end if;
	end process;
end rtl;
