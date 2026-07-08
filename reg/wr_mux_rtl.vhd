architecture rtl of wr_mux is

	use WORK.cpu_defs_pack.all;
	use WORK.reg_defs_pack.all;

begin
	process(select_output, enable, pc_in, mem_in, alu_in)
	begin
		if enable = '0' then
			wr_out <= Null32BitVector;
		else
			case select_output is
				when NoOutput  => wr_out <= Null32BitVector;
				when PcOutput  => wr_out <= pc_in;
				when MemOutput => wr_out <= mem_in;
				when AluOutput => wr_out <= alu_in;
			end case;
		end if;
	end process;
end rtl;
