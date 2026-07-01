entity not1 is
    port ( a : in  bit;
           y : out bit );
end not1;

architecture rtl of not1 is
begin
    y <= not a;
end rtl;