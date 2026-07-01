architecture rtl of main_clk is

use WORK.main_clk_defs_pack.all;

begin
	process
	begin
		for i in 0 to CycleCount loop
			clk <= '1';
			wait for ClockSpeed;
			clk <= '0';
			wait for ClockSpeed;
		end loop;
		wait;
	end process;
end rtl;			
