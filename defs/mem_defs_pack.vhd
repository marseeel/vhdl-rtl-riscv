package mem_defs_pack is

	use WORK.cpu_defs_pack.all;

	subtype MemModeType     is bit_vector (3 downto 0);
	constant MemoryAddrSize :  integer := AddrSize - ByteAddrSize;
	subtype MemDataType     is integer;
	constant MemDataSize    : integer := 8;
	type MemType            is array (integer range 0 to 2**MemoryAddrSize-1) of MemDataType;
	
	
	constant ReadW   : MemModeType  := "0000";
	constant ReadH   : MemModeType  := "0001";
	constant ReadB   : MemModeType  := "0010";
	constant ReadBU  : MemModeType  := "0011";
	constant ReadHU  : MemModeType  := "0101";
	constant WriteW  : MemModeType  := "0110";
	constant WriteH  : MemModeType  := "0111";
	constant WriteB  : MemModeType  := "1000";
	constant Invalid : MemModeType  := "1001";
	constant DumpMem : MemModeType  := "1111";    

	constant MemProgramFilename : string := "program_memory.b";
	constant MemDumpFilename    : string := "out/mem_dump.txt";
	
end mem_defs_pack;
