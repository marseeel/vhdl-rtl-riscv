entity main_clk is
    port(
        clk   : out bit;
        reset : in  bit;
        halt  : in  bit );
end main_clk;
