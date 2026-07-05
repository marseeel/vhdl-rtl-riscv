use WORK.cpu_defs_pack.all;

entity controller is
	port (
		clk       : in  bit;
		rst       : in  bit;
		mem_read  : in  bit;
		mem_write : in  bit;
		reg_write : in  bit;
		branch    : in  bit;
		jump      : in  bit;
		alu_cond  : in  bit;
		pmem_en   : out bit;
		tmp_en    : out bit;
		dmem_en   : out bit;
		rf_wr_en  : out bit;
		pc_ctrl   : out bit_vector(1 downto 0)
	);
end entity controller;