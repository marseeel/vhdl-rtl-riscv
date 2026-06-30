architecture rtl of reg_ff is
begin
	process(clk)
	begin
		if clk = '1' and clk'event then
			if rst = '1' then
				q <= '0';
			else
				if enable = '1' then
					q <= d;
				end if;
			end if;
		end if;
	end process;
end rtl;
