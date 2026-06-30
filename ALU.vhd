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
    signal c_out, n_out, o_out : bit;
  
    signal and_out    : RegDataType;
    signal xor_out    : RegDataType;
    signal or_out     : RegDataType;
    

begin
    carry_in <= func(0);

    adder_inst: entity WORK.Adder
        port map (
          a      => a,
          b      => b,
          c_in   => carry_in,
          d_out  => adder_out,
          c_out  => c_out,
          n_out  => n_out,
          o_out  => o_out
        );

    logic_inst: entity WORK.Logic
        port map (
          a         => a,
          b         => b,
          logic_and => and_out,
          logic_xor => xor_out,
          logic_or  => or_out
        );

    process(func, adder_out, a, b)
        begin
            case func is
                when "0000" => result <= adder_out;
                when "0001" => result <= adder_out;
                when "0010" => result <= a and b;
                when others => result <= a;
        end case;
      end process;

end architecture rtl;