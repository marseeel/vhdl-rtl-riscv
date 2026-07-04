library IEEE;
use IEEE.numeric_bit.all;
use std.textio.all;

use WORK.mem_defs_pack.all;
use WORK.cpu_defs_pack.all;
use WORK.tracer_pack.all;
use WORK.mem_pack.all;

package body tracer_pack is


    function hex_image(bv : bit_vector) return string is
        constant hex_table : string(1 to 16) := "0123456789ABCDEF";
        variable result    : string(1 to (bv'length + 3) / 4);
        variable nibble    : integer;
        variable temp      : bit_vector(bv'length + (4 - (bv'length mod 4)) mod 4 - 1 downto 0);
    begin
        temp := (others => '0');
        temp(bv'length - 1 downto 0) := bv;
        for i in 0 to result'length - 1 loop
            nibble := to_integer(unsigned(temp(i * 4 + 3 downto i * 4)));
            result(result'length - i) := hex_table(nibble + 1);
        end loop;
        return result;
    end hex_image;

    procedure dump_memory (
        constant Mem : in MemType;
        constant filename : in string) is
        file f : text open write_mode is filename;
        variable l : line;
        variable i : integer := 0;
        variable tmp_vec : BusDataType;
    begin
        write(l, string'("+--------+-----------+"));
        writeline(f, l);
        write(l, string'("|Address | Data (Hex)|"));
        writeline(f, l);
        write(l, string'("+--------+-----------+"));
        writeline(f, l);

				print_loop: while (i+3) < Mem'length loop
					  write(l, string'("| "));
					  tmp_vec := bit_vector(to_unsigned(Mem(i+3), MemDataSize)) & bit_vector(to_unsigned(Mem(i+2), MemDataSize)) & bit_vector(to_unsigned(Mem(i+1), MemDataSize)) & bit_vector(to_unsigned(Mem(i), MemDataSize));
            write(l, hex_image(bit_vector(to_unsigned(i, AddrSize))), left, 6);
            write(l, string'(" | "));
            write(l, hex_image(tmp_vec), left, 9);
            write(l, string'(" |"));
            writeline(f, l);
         		i := i + 4;
         		exit print_loop when
         			i >= Mem'length;
        end loop;

        write(l, string'("+--------+-----------+"));
        writeline(f, l);
    end dump_memory;

end tracer_pack;
