library IEEE;
use IEEE.numeric_bit.all;

architecture tb of mem_tb is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;

begin
	process

		variable j : BusDataType;
	
	begin
		for i in 0 to 255 loop
			addr    <= bit_vector(to_unsigned(i, BusDataSize));
			data_in <= bit_vector(to_unsigned(i, BusDataSize));
			mode    <= WriteB;
			w_en    <= '1';
			wait for 10 ns;
			w_en    <= '0';
		end loop;

		wait for 10 ns;

		for i in 0 to 255 loop
			addr <= bit_vector(to_unsigned(i, BusDataSize));
			mode <= ReadB;
			w_en <= '0';
			wait for 10 ns;
			j := data_out;
			wait for 10 ns;
			addr <= bit_vector(to_unsigned(256 + i*4, BusDataSize));
			mode <= WriteW;
			data_in <= j;
			w_en <= '1';
			wait for 10 ns;
			w_en <= '0';
		end loop;

		wait for 10 ns;
		mode <= DumpMem;
		report "Test end";
		wait;
	end process;
end tb;
