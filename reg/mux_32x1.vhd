use WORK.cpu_defs_pack.all;
entity mux_32x1 is
	port(
		select_output : in  RegAddrType;
		data_in       : in  RegDataType;
		enable        : in  bit;
		data_out      : out bit );
end mux_32x1;

