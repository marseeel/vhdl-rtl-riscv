use WORK.cpu_defs_pack.all;

entity fsm is
	port (
		clk       : in  bit;
		rst       : in  bit;
		mem_read  : in  bit;
		mem_write : in  bit;
		reg_write : in  bit;
		pmem_en   : out bit;
		tmp_en    : out bit;
		dmem_en   : out bit;
		rf_wr_en  : out bit;
		pc_write_en : out bit
	);
end entity fsm;
