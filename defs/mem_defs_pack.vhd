package mem_defs_pack is

	subtype MemModeType  is bit_vector (4 downto 0);
	
	constant ReadW  : MemModeType  := "0000";
	constant ReadH  : MemModeType  := "0001";
	constant ReadB  : MemModeType  := "0010";
	constant ReadBU : MemModeType  := "0011";
	constant ReadHU : MemModeType  := "0101";
	constant SaveW  : MemModeType  := "0110";
	constant SaveH  : MemModeType  := "0111";
	constant SaveB  : MemModeType  := "1000";
	
end mem_defs_pack;
