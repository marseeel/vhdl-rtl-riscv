architecture rtl of reg_1bit is
begin
	process (rst, clk)
	begin
		if rst = '1' then
			q_out <= '0';
		elsif clk = '1' and clk'event then
			if enable = '1' then
				q_out <= d_in;
			end if;
		end if;
	end process;
end rtl;
