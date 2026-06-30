entity reg is
	port(
		d_in    : in RegDataType;
		clk     : in bit;
		rst     : in bit;
		enable  : in bit;
		q_out   : out RegDataType );
end reg;
