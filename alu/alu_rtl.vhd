library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;
use WORK.alu_defs_pack.all;

architecture rtl of alu is
    signal carry_in   : bit;
    signal adder_out  : RegDataType;
    signal c_out, n_out, o_out, z_out : bit;
  
    signal and_out    : RegDataType;
    signal xor_out    : RegDataType;
    signal or_out     : RegDataType;
    signal sll_out    : RegDataType;
    signal srl_out    : RegDataType;
    signal sra_out    : RegDataType;
    
    signal cmp_eq_out  : RegDataType;
    signal cmp_neq_out : RegDataType;
    signal cmp_lt_out  : RegDataType;
    signal cmp_ltu_out : RegDataType;
    signal cmp_ge_out  : RegDataType;
    signal cmp_geu_out : RegDataType;
begin

      with func select
          carry_in <= '1' when FuncSub,
                 '1' when FuncCmpEq,
                 '1' when FuncCmpNeq,
                 '1' when FuncCmpLt,
                 '1' when FuncCmpLtu,
                 '1' when FuncCmpGe,
                 '1' when FuncCmpGeu,
                 '0' when others; 

    adder_inst: entity WORK.alu_adder(rtl)
        generic map (
          width => 32
        )
        port map (
          a      => a,
          b      => b,
          c_in   => carry_in,
          d_out  => adder_out,
          c_out  => c_out,
          n_out  => n_out,
          o_out  => o_out,
          z_out  => z_out
        );

    logic_inst: entity WORK.alu_logic
        port map (
          a         => a,
          b         => b,
          logic_and => and_out,
          logic_xor => xor_out,
          logic_or  => or_out
        );

    cmp_inst: entity WORK.alu_cmp
        port map (
          z_in    => z_out,
          n_in    => n_out,
          o_in    => o_out,
          c_in    => c_out,
          cmp_eq  => cmp_eq_out,
          cmp_neq => cmp_neq_out,
          cmp_lt  => cmp_lt_out,
          cmp_ltu => cmp_ltu_out,
          cmp_ge  => cmp_ge_out,
          cmp_geu => cmp_geu_out
        );

    shifter_inst: entity WORK.alu_shifter(rtl)
        port map (
          shift_in               => a,
          shamt                  => b(4 downto 0),
          logical_left_shift     => sll_out,
          logical_right_shift    => srl_out,
          arithmetic_right_shift => sra_out
        );

    process(func, adder_out, and_out, or_out, xor_out, sll_out, srl_out, sra_out, cmp_eq_out, cmp_neq_out, cmp_lt_out, cmp_ltu_out, cmp_ge_out, cmp_geu_out, a)
        begin
            branch_cond <= '0';
            case func is
                when FuncAdd	 	=> result <= adder_out;     -- ADD
                when FuncSub	 	=> result <= adder_out;     -- SUB
                when FuncAnd	 	=> result <= and_out;       -- AND
                when FuncOr 	 	=> result <= or_out;        -- OR
                when FuncXor	 	=> result <= xor_out;       -- XOR
                when FuncSll    => result <= sll_out;
                when FuncSrl    => result <= srl_out;
                when FuncSra    => result <= sra_out;
                when FuncCmpEq  => result <= cmp_eq_out;    -- EQ
                                   branch_cond <= cmp_eq_out(0);
                when FuncCmpNeq => result <= cmp_neq_out;   -- NEQ
                                   branch_cond <= cmp_neq_out(0);
                when FuncCmpLt  => result <= cmp_lt_out;    -- LT
                                   branch_cond <= cmp_lt_out(0);
                when FuncCmpLtu => result <= cmp_ltu_out;   -- LTU
                                   branch_cond <= cmp_ltu_out(0);
                when FuncCmpGe  => result <= cmp_ge_out;    -- GE
                                   branch_cond <= cmp_ge_out(0);
                when FuncCmpGeu => result <= cmp_geu_out;   -- GEU
                                   branch_cond <= cmp_geu_out(0);
                when others => result <= a;
        end case;
      end process;

end architecture rtl;
