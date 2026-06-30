architecture rtl of mux_32x1 is

use WORK.cpu_defs_pack.all;

begin
	process(select_output, enable)
	begin
		if enable = '0' then
			data_out <= '0';
		else
			case select_output is
				when "00000" => data_out <= data_in(0);
				when "00001" => data_out <= data_in(1);
				when "00010" => data_out <= data_in(2);
				when "00011" => data_out <= data_in(3);
				when "00100" => data_out <= data_in(4);
				when "00101" => data_out <= data_in(5);
				when "00110" => data_out <= data_in(6);
				when "00111" => data_out <= data_in(7);
				when "01000" => data_out <= data_in(8);
				when "01001" => data_out <= data_in(9);
				when "01010" => data_out <= data_in(10);
				when "01011" => data_out <= data_in(11);
				when "01100" => data_out <= data_in(12);
				when "01101" => data_out <= data_in(13);
				when "01110" => data_out <= data_in(14);
				when "01111" => data_out <= data_in(15);
				when "10000" => data_out <= data_in(16);
				when "10001" => data_out <= data_in(17);
				when "10010" => data_out <= data_in(18);
				when "10011" => data_out <= data_in(19);
				when "10100" => data_out <= data_in(20);
				when "10101" => data_out <= data_in(21);
				when "10110" => data_out <= data_in(22);
				when "10111" => data_out <= data_in(23);
				when "11000" => data_out <= data_in(24);
				when "11001" => data_out <= data_in(25);
				when "11010" => data_out <= data_in(26);
				when "11011" => data_out <= data_in(27);
				when "11100" => data_out <= data_in(28);
				when "11101" => data_out <= data_in(29);
				when "11110" => data_out <= data_in(30);
				when "11111" => data_out <= data_in(31);
			end case;
		end if;
	end process;
end rtl;				
