package ctrl_defs_pack is

	subtype AluASelType is bit_vector (1 downto 0);
	constant AluASelReg1   : AluASelType := "00";
	constant AluASelPC     : AluASelType := "01";
	constant AluASelImm    : AluASelType := "10";
	constant AluASelZero   : AluASelType := "11";

	subtype AluBSelType is bit_vector (1 downto 0);
	constant AluBSelReg2   : AluBSelType := "00";
	constant AluBSelImm    : AluBSelType := "01";
	constant AluBSelPcImm  : AluBSelType := "10";
	constant AluBSelZero   : AluBSelType := "11";

end ctrl_defs_pack;
