entity or2 is
    port ( a : in  bit;
           b : in  bit;
           y : out bit );
end or2;

architecture rtl of or2 is
begin
    y <= a or b;
end rtl;