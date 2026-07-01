architecture rtl of reg_file is

	use WORK.cpu_defs_pack.all;
	
	signal reg_arr_data: RegType;
	signal wr_dmux_out:  RegDataType;
	
--	signal r0_data_in:  RegDataType;
begin
--	rd1_dmux: entity WORK.dmux_1x32(rtl) port map(rd1_addr, '1', '1', rd1_dmux_out);
--	rd2_dmux: entity WORK.dmux_1x32(rtl) port map(rd2_addr, '1', '1', rd2_dmux_out);
	wr_dmux:  entity WORK.dmux_1x32(rtl) port map(wr_addr, '1', wr, wr_dmux_out);
	reg1: for i in 0 to 31 generate
		reg2: entity WORK.reg(rtl) port map(wr_data, clk, '0', wr_dmux_out(i), reg_arr_data(i));
	end generate;
	process(clk)
	begin
		if clk = '1' and clk'event then
			case rd1_addr is
				when "00000" => rd1_data <= Null32BitVector;
				when "00001" => rd1_data <= reg_arr_data(1);
				when "00010" => rd1_data <= reg_arr_data(2);
				when "00011" => rd1_data <= reg_arr_data(3);
				when "00100" => rd1_data <= reg_arr_data(4);
				when "00101" => rd1_data <= reg_arr_data(5);
				when "00110" => rd1_data <= reg_arr_data(6);
				when "00111" => rd1_data <= reg_arr_data(7);
				when "01000" => rd1_data <= reg_arr_data(8);
				when "01001" => rd1_data <= reg_arr_data(9);
				when "01010" => rd1_data <= reg_arr_data(10);
				when "01011" => rd1_data <= reg_arr_data(11);
				when "01100" => rd1_data <= reg_arr_data(12);
				when "01101" => rd1_data <= reg_arr_data(13);
				when "01110" => rd1_data <= reg_arr_data(14);
				when "01111" => rd1_data <= reg_arr_data(15);
				when "10000" => rd1_data <= reg_arr_data(16);
				when "10001" => rd1_data <= reg_arr_data(17);
				when "10010" => rd1_data <= reg_arr_data(18);
				when "10011" => rd1_data <= reg_arr_data(19);
				when "10100" => rd1_data <= reg_arr_data(20);
				when "10101" => rd1_data <= reg_arr_data(21);
				when "10110" => rd1_data <= reg_arr_data(22);
				when "10111" => rd1_data <= reg_arr_data(23);
				when "11000" => rd1_data <= reg_arr_data(24);
				when "11001" => rd1_data <= reg_arr_data(25);
				when "11010" => rd1_data <= reg_arr_data(26);
				when "11011" => rd1_data <= reg_arr_data(27);
				when "11100" => rd1_data <= reg_arr_data(28);
				when "11101" => rd1_data <= reg_arr_data(29);
				when "11110" => rd1_data <= reg_arr_data(30);
				when "11111" => rd1_data <= reg_arr_data(31);
			end case;
		case rd2_addr is
				when "00000" => rd2_data <= Null32BitVector;
				when "00001" => rd2_data <= reg_arr_data(1);
				when "00010" => rd2_data <= reg_arr_data(2);
				when "00011" => rd2_data <= reg_arr_data(3);
				when "00100" => rd2_data <= reg_arr_data(4);
				when "00101" => rd2_data <= reg_arr_data(5);
				when "00110" => rd2_data <= reg_arr_data(6);
				when "00111" => rd2_data <= reg_arr_data(7);
				when "01000" => rd2_data <= reg_arr_data(8);
				when "01001" => rd2_data <= reg_arr_data(9);
				when "01010" => rd2_data <= reg_arr_data(10);
				when "01011" => rd2_data <= reg_arr_data(11);
				when "01100" => rd2_data <= reg_arr_data(12);
				when "01101" => rd2_data <= reg_arr_data(13);
				when "01110" => rd2_data <= reg_arr_data(14);
				when "01111" => rd2_data <= reg_arr_data(15);
				when "10000" => rd2_data <= reg_arr_data(16);
				when "10001" => rd2_data <= reg_arr_data(17);
				when "10010" => rd2_data <= reg_arr_data(18);
				when "10011" => rd2_data <= reg_arr_data(19);
				when "10100" => rd2_data <= reg_arr_data(20);
				when "10101" => rd2_data <= reg_arr_data(21);
				when "10110" => rd2_data <= reg_arr_data(22);
				when "10111" => rd2_data <= reg_arr_data(23);
				when "11000" => rd2_data <= reg_arr_data(24);
				when "11001" => rd2_data <= reg_arr_data(25);
				when "11010" => rd2_data <= reg_arr_data(26);
				when "11011" => rd2_data <= reg_arr_data(27);
				when "11100" => rd2_data <= reg_arr_data(28);
				when "11101" => rd2_data <= reg_arr_data(29);
				when "11110" => rd2_data <= reg_arr_data(30);
				when "11111" => rd2_data <= reg_arr_data(31);
			end case;
		end if;
	end process;
end rtl;
