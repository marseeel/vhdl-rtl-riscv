library IEEE;
use WORK.cpu_defs_pack.all;

entity mux2 is
    port (
        a   : in  RegDataType;
        b   : in  RegDataType;
        sel : in  bit;
        y   : out RegDataType
    );
end entity mux2;

architecture rtl of mux2 is
    use WORK.rtl_components.all;

    signal a1_output      : RegDataType;
    signal a2_output      : RegDataType;
    signal select_inverted : bit;
begin
    invert_select : not1 port map(a => sel, y => select_inverted);

    gen_muxes : for i in 0 to RegDataSize - 1 generate
    begin
        a1 : and2 port map(a => select_inverted, b => a(i), y => a1_output(i));
        a2 : and2 port map(a => sel, b => b(i), y => a2_output(i));
        o1 : or2 port map(a => a1_output(i), b => a2_output(i), y => y(i));
    end generate;
end architecture rtl;
