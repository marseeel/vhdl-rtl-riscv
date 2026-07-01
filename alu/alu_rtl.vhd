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

    adder_inst: entity WORK.alu_adder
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

    process(func, adder_out, and_out, or_out, xor_out, cmp_eq_out, cmp_neq_out, cmp_lt_out, cmp_ltu_out, cmp_ge_out, cmp_geu_out, a)
        begin
            case func is
                when FuncAdd	 	=> result <= adder_out;     -- ADD
                when FuncSub	 	=> result <= adder_out;     -- SUB
                when FuncAnd	 	=> result <= and_out;       -- AND
                when FuncOr 	 	=> result <= or_out;        -- OR
                when FuncXor	 	=> result <= xor_out;       -- XOR
                when FuncCmpEq  => result <= cmp_eq_out;    -- EQ
                when FuncCmpNeq => result <= cmp_neq_out;   -- NEQ
                when FuncCmpLt  => result <= cmp_lt_out;    -- LT
                when FuncCmpLtu => result <= cmp_ltu_out;   -- LTU
                when FuncCmpGe  => result <= cmp_ge_out;    -- GE
                when FuncCmpGeu => result <= cmp_geu_out;   -- GEU
                when others => result <= a;
        end case;
      end process;

end architecture rtl;
