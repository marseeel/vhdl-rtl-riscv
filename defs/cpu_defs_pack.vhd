library ieee;
use ieee.std_logic_1164.all;
use std.textio.all;

package cpu_defs_pack is

    -- PC, addr wire of bus, memory depth
    constant AddrSize           : integer := 16;
    constant ByteAddrSize       : integer := 2;
    constant MemoryAddrSize     : integer := AddrSize - ByteAddrSize;
    -- instruction size
    constant InstrSize          : integer := 32;
    -- data wire of bus, memory width
    constant BusDataSize        : integer := 32;
    -- register sizes
    constant RegDataSize        : integer := 32;
    constant RegAddrSize        : integer := 5;
    constant OpCodeSize         : integer := 7;
    constant ImmediateISize     : integer := 12;
    constant ImmediateBSize     : integer := 13;
    constant UpperImmediateSize : integer := 20;
    constant ImmediateUJSize    : integer := 21;

    subtype UpperImmediateType is bit_vector (UpperImmediateSize-1 downto 0);
    subtype ImmediateUJType    is bit_vector (ImmediateUJSize-1 downto 0);
    subtype RegAddrType				 is bit_vector (RegAddrSize-1 downto 0);
    subtype ImmediateIType 		 is bit_vector (ImmediateISize-1 downto 0);
    subtype ImmediateBType		 is bit_vector (ImmediateBSize-1 downto 0);
    subtype OpCodeType				 is bit_vector (OpCodeSize-1 downto 0);
    subtype AddrType					 is bit_vector (AddrSize-1 downto 0);
    subtype InstrType 				 is bit_vector (InstrSize-1 downto 0);
    subtype BusDataType				 is bit_vector (BusDataSize-1 downto 0);
    subtype RegDataType				 is bit_vector (RegDataSize-1 downto 0);

    type RegType is array (integer range 0 to 2**RegAddrSize-1) of RegDataType;
    type MemType is array(integer range 0 to 2**MemoryAddrSize-1) of BusDataType;

		constant Null32BitVector    : RegDataType := (others=>'0');
		constant Null5BitVector     : RegAddrType := (others=>'0');

end cpu_defs_pack;
