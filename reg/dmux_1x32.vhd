use WORK.cpu_defs_pack.all;

entity dmux_1x32 is
	port(
		select_output : in  RegAddrType;
		data_in       : in  bit;
		enable        : in  bit;
		data_out      : out RegDataType );
end dmux_1x32;
		
