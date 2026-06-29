entity reg is
	port(
		d_in    : in RegDataType;
		rst     : in bit;
		enable  : in bit;
		clk     : in bit;
		q_out   : out RegDataType );
end reg;
