library IEEE;
use WORK.cpu_defs_pack.all;

entity CMP is
	port (
		z_in    : in  bit; -- flags from Adder
		n_in    : in  bit;
		o_in    : in  bit;
		c_in    : in  bit;
		cmp_eq  : out RegDataType;
		cmp_neq : out RegDataType;
		cmp_lt  : out RegDataType;
		cmp_ltu : out RegDataType
	);
end entity CMP;

architecture rtl of CMP is
	use WORK.rtl_components.all;
	signal eq, neq, lt, ltu : bit;
	
	-- Helper function to convert a single flag bit to 32-bit RegDataType
	function make_result(flag : bit) return RegDataType is
		variable res : RegDataType := (others => '0');
	begin
		res(0) := flag;
		return res;
	end function;
begin
	-- Equal = Zero flag (a - b = 0)
	eq <= z_in;

	-- Not Equal = not Zero flag (a - b != 0)
	neq_gate: not1 port map (a => z_in, y => neq);

	-- Signed Less Than = Negative XOR Overflow (n xor o)
	lt_gate: xor2 port map (a => n_in, b => o_in, y => lt);

	-- Unsigned Less Than = inverted Carry flag (borrow in subtraction)
	ltu_gate: not1 port map (a => c_in, y => ltu);

	cmp_eq  <= make_result(eq);
	cmp_neq <= make_result(neq);
	cmp_lt  <= make_result(lt);
	cmp_ltu <= make_result(ltu);

end architecture rtl;
