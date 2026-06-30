entity d_flipflop is
	port( 
		d      : in bit;
		clk    : in bit;
		rst    : in bit;
		enable : in bit;
		q      : out bit );
end d_flipflop;
