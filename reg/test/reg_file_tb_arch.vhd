library IEEE;
use IEEE.numeric_bit.all;

architecture tb of reg_file_tb is

	use WORK.cpu_defs_pack.all;

begin
	process
	begin
--		init of values
		rd1_addr <= Null5BitVector;
		rd2_addr <= Null5BitVector;
		wr_addr  <= Null5BitVector;
		wr       <= '0';
--		rd1_data <= Null32BitVector;
--		rd2_data <= Null32BitVector;
		wr_data  <= Null32BitVector;
--  	write data to registers
		for reg in 0 to 31 loop
			wait until clk = '1';
			wr <= '1';
			wr_addr <= bit_vector(to_unsigned(reg,RegAddrSize));
			wr_data <= bit_vector(to_unsigned(reg,RegDataSize));
		end loop;

		wr       <= '0';
		wr_data  <= Null32BitVector;
		wr_addr  <= Null5BitVector;

--		read stuff back from registers
		for reg in 0 to 31 loop
			wait until clk = '1';
			rd1_addr <= bit_vector(to_unsigned(reg,RegAddrSize));
		end loop;

		for reg in 0 to 31 loop
			wait until clk = '1';
			rd2_addr <= bit_vector(to_unsigned(reg,RegAddrSize));
		end loop;
		report "Test end";
		wait;
	end process;				
end tb;
