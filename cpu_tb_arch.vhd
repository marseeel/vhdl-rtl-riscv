architecture tb of cpu_tb is
begin
	process
	begin
		reset <= '1';
		wait for 10 us;
		reset <= '0';

		wait until is_halted = '1';
		wait;
	end process;
end tb;
