use WORK.cpu_defs_pack.all;
use WORK.alu_defs_pack.all;
use WORK.reg_defs_pack.all;
use WORK.mem_defs_pack.all;
use WORK.ctrl_defs_pack.all;
use WORK.decoder_defs_pack.all;

entity instr_decoder is
	port (
		instr        : in  InstrType;

		rs1_addr     : out RegAddrType;
		rs2_addr     : out RegAddrType;
		rd_addr      : out RegAddrType;

		imm          : out RegDataType;

		alu_func     : out AluFuncType;

		operand_ALU_a  : out AluASelType;
		operand_ALU_b  : out AluBSelType;

		reg_write    : out bit;
		mem_read     : out bit;
		mem_write    : out bit;
		mem_mode		 : out MemModeType;
		branch       : out bit;                    
		jump         : out bit;                    
		wr_sel       : out WrMuxSelectorType;
		sel_pc_alu   : out bit;
		should_halt  : out bit
	);
end entity instr_decoder;
