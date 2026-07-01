library IEEE;
use IEEE.numeric_bit.all;

architecture func of mem is

	use WORK.cpu_defs_pack.all;
	use WORK.mem_pack.all;

  begin
    process(w_en, addr, data_in)
			variable mem_matrix  : MemType := init_memory("program_memory.b");
	    variable addr_int    : natural;
	    variable data_in_int : natural;
    begin
    -- conditional write
    addr_int    := to_integer(UNSIGNED(addr));
    data_in_int := to_integer(UNSIGNED(data_in));
      if w_en = '1' then
      mem_matrix(addr_int) := data_in_int;
    end if;
    -- continuous read
    data_out <= bit_vector(to_unsigned(mem_matrix(addr_int),BusDataSize));
  end process;
end func;
