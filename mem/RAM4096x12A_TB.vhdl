library IEEE;
use IEEE.numeric_bit.all;

entity RAM4096x12A_TB is
	port(
		w_en    : out bit;
		addr    : out bit_vector(11 downto 0);
		data_in : out bit_vector(11 downto 0);
		out_one : in  bit_vector(11 downto 0);
		out_two : in  bit_vector(11 downto 0)
	);
end RAM4096x12A_TB;

architecture TB of RAM4096x12A_TB is
begin
	process
	begin
		for addr_v in 0 to 4095 loop
			-- clear memory
			addr <= bit_vector(to_unsigned(addr_v,12));
			data_in <= X"000";
			w_en <= '1'; wait for 1 ns;
			w_en <= '0'; wait for 1 ns;
		end loop;
		
		for addr_v in 0 to 4095 loop
			-- write data
			addr <= bit_vector(to_unsigned(addr_v,12));
			data_in <= bit_vector(to_unsigned(addr_v,12));
			w_en <= '1'; wait for 1 ns;
			w_en <= '0'; wait for 1 ns;
		end loop;
		
		wait for 10 ns;
		
		for addr_v in 0 to 4095 loop
			-- compare data
			addr <= bit_vector(to_unsigned(addr_v,12));
			w_en <= '0'; 
			wait for 1 ns;
			assert (out_one = out_two)
				report "Mismatch"
				severity error;
		end loop;
		
		report "Succesful";
		wait;
	end process;

end TB;
