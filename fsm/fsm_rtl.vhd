architecture rtl of fsm is
	type StateType is (IF_STATE, DE_EX_STATE, MEM_STATE, RD_STATE);
	signal state : StateType;
begin
	nextstate_proc: process(clk, rst)
	begin
		if rst = '1' then
			state <= IF_STATE;
		elsif clk = '1' and clk'event then
			case state is
				when IF_STATE =>
					state <= DE_EX_STATE;
				when DE_EX_STATE =>
					if mem_read = '1' or mem_write = '1' then
						state <= MEM_STATE;
					elsif reg_write = '1' then
						state <= RD_STATE;
					else
						state <= IF_STATE;
					end if;
				when MEM_STATE =>
					if mem_read = '1' then
						state <= RD_STATE;
					else
						state <= IF_STATE;
					end if;
				when RD_STATE =>
					state <= IF_STATE;
			end case;
		end if;
	end process;

	output_proc: process(state, mem_read, mem_write, reg_write, branch, jump, alu_cond)
	begin
		pmem_en  <= '0';
		tmp_en   <= '0';
		dmem_en  <= '0';
		rf_wr_en <= '0';
--		pc_ctrl  <= "00";
		pc_ctrl  <= '0';

		case state is
			when IF_STATE =>
				pmem_en <= '1';

			when DE_EX_STATE =>
				tmp_en <= '1';
				if mem_read = '0' and mem_write = '0' and reg_write = '0' then
					if branch = '1' and alu_cond = '1' then
--						pc_ctrl <= "10";
						pc_ctrl <= '1';
					else
--						pc_ctrl <= "01";
						pc_ctrl <= '1';
					end if;
				end if;

			when MEM_STATE =>
				dmem_en <= '1';
				if mem_read = '1' then
					tmp_en <= '1';
				else
--					pc_ctrl <= "01";
					pc_ctrl <= '1';
				end if;

			when RD_STATE =>
				rf_wr_en <= '1';
				if jump = '1' then
--					pc_ctrl <= "10";
					pc_ctrl <= '1';
				else
--					pc_ctrl <= "01";
					pc_ctrl <= '1';
				end if;
		end case;
	end process;

end architecture rtl;
