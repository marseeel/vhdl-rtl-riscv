use WORK.cpu_defs_pack.all;
use WORK.alu_defs_pack.all;
use WORK.reg_defs_pack.all;


entity instr_decoder is
	port (
		instr        : in  InstrType;

		rs1_addr     : out RegAddrType;
		rs2_addr     : out RegAddrType;
		rd_addr      : out RegAddrType;

		imm          : out RegDataType;

		alu_func     : out AluFuncType;
		alu_src_imm  : out bit;                    
		alu_a_sel    : out bit_vector(1 downto 0); 

		reg_write    : out bit;
		mem_read     : out bit;
		mem_write    : out bit;
		mem_width    : out bit_vector(1 downto 0); 
		mem_unsigned : out bit;                    
		branch       : out bit;                    
		jump         : out bit;                    
		wr_sel       : out WrMuxSelectorType;
		should_halt  : out bit
	);
end entity instr_decoder;
