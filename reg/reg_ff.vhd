entity reg_ff is
	port( 
		d      : in bit;
		clk    : in bit;
		rst    : in bit;
		enable : in bit;
		q      : out bit );
end reg_ff;
