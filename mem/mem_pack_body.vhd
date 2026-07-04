library IEEE;
--use IEEE.numeric_std.all;

use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;

package body mem_pack is 

    impure function init_memory (filename: string) return MemType is
        file f : text open read_mode is filename;
        variable l       : line;
        variable mem     : MemType := (others => 0);
        variable success : boolean;
        variable v       : BusDataType;
        variable i       : integer := 0;
    begin

       outest: loop 
            exit when endfile (f);
            readline (f, l);
            success := TRUE;
            while success loop
                read (l, v, success);
                if success then
                    mem (i+3)   := to_integer(UNSIGNED(v(31 downto 24)));
                    mem (i+2)   := to_integer(UNSIGNED(v(23 downto 16)));
                    mem (i+1)   := to_integer(UNSIGNED(v(15 downto 8)));
                    mem (i)     := to_integer(UNSIGNED(v(7 downto 0)));
                    i := i+4;
                    exit outest when
                        i >= 2**MemoryAddrSize -1;
                end if;
            end loop;
        end loop;
        
        return mem;
    end function init_memory;
end package body mem_pack;
