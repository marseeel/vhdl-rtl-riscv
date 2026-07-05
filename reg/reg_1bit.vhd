entity reg_1bit is
	port(
		d_in     : in  bit;
		clk      : in  bit;
		rst      : in  bit;
		enable   : in  bit;
		q_out    : out bit
	);
end reg_1bit;
