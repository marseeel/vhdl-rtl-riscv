architecture rtl of FSM is

	type StateType is (IF_STATE, DE_STATE, EX_STATE, MEM_STATE, RD_STATE);
	signal state : StateType;

begin

	nextstate_proc: process(clk, rst)
	begin
		if rst = '1' then
			state <= IF_STATE;
		elsif clk = '1' and clk'event then
			case state is
				when IF_STATE  => state <= DE_STATE;
				when DE_STATE  => state <= EX_STATE;
				when EX_STATE  => state <= MEM_STATE;
				when MEM_STATE => state <= RD_STATE;
				when RD_STATE  => state <= IF_STATE;
			end case;
		end if;
	end process;

	output_proc: process(state, mem_read, mem_write, branch, jump, alu_cond)
	begin
		pmem_en  <= '0';
		tmp_en   <= '0';
		dmem_en  <= '0';
		rf_wr_en <= '0';
		pc_ctrl  <= "00";

		case state is

			when IF_STATE =>
				pmem_en <= '1';

			when DE_STATE =>
				null;

			when EX_STATE =>
				tmp_en <= '1';

			when MEM_STATE =>
				tmp_en <= '1';
				if mem_read = '1' or mem_write = '1' then
					dmem_en <= '1';
				end if;

			when RD_STATE =>
				rf_wr_en <= '1';
				if jump = '1' or (branch = '1' and alu_cond = '1') then
					pc_ctrl <= "10";
				else
					pc_ctrl <= "01";
				end if;

		end case;
	end process;

end architecture rtl;