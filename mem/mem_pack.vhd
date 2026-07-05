library IEEE;
--use IEEE.std_logic_1164.all;
--use IEEE.numeric_std.all;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;
use WORK.mem_defs_pack.all;
use std.textio.all;
use std.textio.all;

package mem_pack is
	impure function init_memory (filename: string) return MemType;

end ;
