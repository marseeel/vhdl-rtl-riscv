library IEEE;
use IEEE.numeric_bit.all;

architecture func of mem is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_defs_pack.all;
	use WORK.mem_pack.all;
	use WORK.tracer_pack.all;

  begin
    process(mode, w_en, addr, data_in, is_halted)
			variable mem_matrix  : MemType := init_memory(MemProgramFilename);
	    variable addr_int    : natural;
	    variable data_in_int : integer;
    begin

		if is_halted = '1' and is_halted'event then
			dump_memory(mem_matrix, MemDumpFilename);
			wait;
		end if;

		addr_int    := to_integer(UNSIGNED(addr));
--    data_in_int := to_integer(UNSIGNED(data_in));

		case mode is
			when ReadW   => 
				data_out <=
					bit_vector(to_unsigned(mem_matrix(addr_int+3), MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int+2), MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int+1), MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
			when ReadH   =>
				if signed(bit_vector(to_unsigned(mem_matrix(addr_int+1), MemDataSize))) < 0 then
					data_out <=
						bit_vector(to_unsigned(255, MemDataSize)) & 
						bit_vector(to_unsigned(255, MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int+1), MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
				else
					data_out <=
						bit_vector(to_unsigned(0, MemDataSize)) & 
						bit_vector(to_unsigned(0, MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int+1), MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
				end if;
			when ReadB   =>
				if signed(bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize))) < 0 then
					data_out <=
						bit_vector(to_unsigned(255, MemDataSize)) & 
						bit_vector(to_unsigned(255, MemDataSize)) & 
						bit_vector(to_unsigned(255, MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
				else
					data_out <=
						bit_vector(to_unsigned(0, MemDataSize)) & 
						bit_vector(to_unsigned(0, MemDataSize)) & 
						bit_vector(to_unsigned(0, MemDataSize)) & 
						bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
				end if;
			when ReadHU  => 
				data_out <=
					bit_vector(to_unsigned(0, MemDataSize)) & 
					bit_vector(to_unsigned(0, MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int+1), MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
			when ReadBU  => 
				data_out <=
					bit_vector(to_unsigned(0, MemDataSize)) & 
					bit_vector(to_unsigned(0, MemDataSize)) & 
					bit_vector(to_unsigned(0, MemDataSize)) & 
					bit_vector(to_unsigned(mem_matrix(addr_int), MemDataSize));
			when DumpMem => dump_memory(mem_matrix, MemDumpFilename);
			when others =>
					data_out <= bit_vector(to_unsigned(0, BusDataSize));
		end case;
		if w_en = '1' then
			case mode is
				when WriteW  =>
					mem_matrix(addr_int+3) := to_integer(UNSIGNED(data_in(31 downto 24)));
					mem_matrix(addr_int+2) := to_integer(UNSIGNED(data_in(23 downto 16)));
					mem_matrix(addr_int+1) := to_integer(UNSIGNED(data_in(15 downto 8)));
					mem_matrix(addr_int)   := to_integer(UNSIGNED(data_in(7 downto 0)));
				when WriteH  =>
					mem_matrix(addr_int+1) := to_integer(UNSIGNED(data_in(15 downto 8)));
					mem_matrix(addr_int)   := to_integer(UNSIGNED(data_in(7 downto 0)));
				when WriteB  =>
					mem_matrix(addr_int)   := to_integer(UNSIGNED(data_in(7 downto 0)));
				when others  =>
					data_out <= bit_vector(to_unsigned(0, BusDataSize));
	    end case;
	  end if;
  end process;
end func;
