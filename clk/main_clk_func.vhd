architecture func of main_clk is

use WORK.main_clk_defs_pack.all;

begin
	process
	begin
		if halt = '1' then
			wait;
		end if;
		if reset = '0' then
			clk <= '1';
			wait for ClockSpeed;
			clk <= '0';
			wait for ClockSpeed;
		else
			clk <= '0';
			wait for ClockSpeed;
		end if;
--		clock_loop: for i in 0 to CycleCount loop
--			if halt  = '1' then
--				exit clock_loop;
--			end if;
--			if reset = '0' then
--				clk <= '1';
--				wait for ClockSpeed;
--				clk <= '0';
--				wait for ClockSpeed;
--			else
--				clk <= '0';
--				wait for ClockSpeed;
--			end if;
--		end loop;
--		wait;
	end process;
end func;
