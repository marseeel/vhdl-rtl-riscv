library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;
use std.textio.all;

package tracer_pack is
    
    function hex_image(bv : bit_vector) return string;
    
    procedure dump_memory (
        constant Mem : in MemType;
        constant filename : in string
    );

end tracer_pack;
