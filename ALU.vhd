library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity ALU is
  port (
    a       : in  RegDataType;             
    b       : in  RegDataType;             
    func    : in  bit_vector(3 downto 0); 
    result  : out RegDataType 
  );
  
end entity ALU;

architecture rtl of ALU is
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
begin

      with func select
          carry_in <= '1' when "0001",
                '1' when "1000",
                '1' when "1001",
                '1' when "1010",
                '1' when "1011",
                '0' when others; 

    adder_inst: entity WORK.Adder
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

    logic_inst: entity WORK.Logic
        port map (
          a         => a,
          b         => b,
          logic_and => and_out,
          logic_xor => xor_out,
          logic_or  => or_out
        );

    cmp_inst: entity WORK.CMP
        port map (
          z_in    => z_out,
          n_in    => n_out,
          o_in    => o_out,
          c_in    => c_out,
          cmp_eq  => cmp_eq_out,
          cmp_neq => cmp_neq_out,
          cmp_lt  => cmp_lt_out,
          cmp_ltu => cmp_ltu_out
        );

    process(func, adder_out, and_out, or_out, xor_out, cmp_eq_out, cmp_neq_out, cmp_lt_out, cmp_ltu_out, a)
        begin
            case func is
                when "0000" => result <= adder_out;     -- ADD
                when "0001" => result <= adder_out;     -- SUB
                when "0010" => result <= and_out;       -- AND
                when "0011" => result <= or_out;        -- OR
                when "0100" => result <= xor_out;       -- XOR
                when "1000" => result <= cmp_eq_out;    -- EQ
                when "1001" => result <= cmp_neq_out;   -- NEQ
                when "1010" => result <= cmp_lt_out;    -- LT
                when "1011" => result <= cmp_ltu_out;   -- LTU
                when others => result <= a;
        end case;
      end process;

end architecture rtl;