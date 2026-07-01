package reg_defs_pack is

	subtype WrMuxSelectorType is bit_vector (2 downto 0);
	
	constant NoOutput  : WrMuxSelectorType := "00";
	constant PcOutput  : WrMuxSelectorType := "01";
	constant MemOutput : WrMuxSelectorType := "10";
	constant AluOutput : WrMuxSelectorType := "11";
	
end reg_defs_pack;
