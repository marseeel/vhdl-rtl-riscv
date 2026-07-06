architecture rtl of operand_mux is
	use WORK.cpu_defs_pack.all;
begin
	process(sel_alu_a, sel_alu_b, sel_mem, reg_data1, reg_data2, pc, immediate, pc_ctrl_imm)
	begin
		-- ALU A Selection
		case sel_alu_a is
			when RegDataSel =>
				alu_a <= reg_data1;
			when PcSel =>
				alu_a <= pc;
			when ImmSel =>
				alu_a <= immediate;
			when others =>
				alu_a <= Null32BitVector;
		end case;

		-- ALU B Selection
		case sel_alu_b is
			when "00" =>
				alu_b <= reg_data2;
			when "01" =>
				alu_b <= immediate;
			when "10" =>
				alu_b <= pc_ctrl_imm;
			when others =>
				alu_b <= Null32BitVector;
		end case;

		-- Memory Store Data Selection
		case sel_mem is
			when '0' =>
				mem_store <= reg_data2;
			when others =>
				mem_store <= immediate;
		end case;
	end process;
end rtl;
