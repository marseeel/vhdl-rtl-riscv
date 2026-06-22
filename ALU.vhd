library IEEE;
use IEEE.numeric_bit.all;

use WORK.cpu_defs_pack.all;

entity ALU is
  port (
    a       : in  RegDataType;             
    b       : in  RegDataType;             
    op      : in  bit_vector(3 downto 0); 
    result  : out RegDataType;             
    zero    : out bit                    
 
end entity ALU;

architecture rtl of ALU is
  constant ALU_ADD  : bit_vector(3 downto 0) := "0000";  
  constant ALU_SUB  : bit_vector(3 downto 0) := "0001";  
  constant ALU_AND  : bit_vector(3 downto 0) := "0010";  
  constant ALU_OR   : bit_vector(3 downto 0) := "0011"; 
  constant ALU_XOR  : bit_vector(3 downto 0) := "0100";  
  constant ALU_SLL  : bit_vector(3 downto 0) := "0101";  
  constant ALU_SRL  : bit_vector(3 downto 0) := "0110";  
  constant ALU_SRA  : bit_vector(3 downto 0) := "0111";  
  constant ALU_SLT  : bit_vector(3 downto 0) := "1000";  
  constant ALU_SLTU : bit_vector(3 downto 0) := "1001";  

  signal shamt : integer range 0 to 31;
  signal internal_result : RegDataType;

begin
process(a, b, op)
  begin
    shamt <= to_integer(unsigned(b(4 downto 0)));
    case op is
      when ALU_ADD => internal_result <= bit_vector(signed(a) + signed(b));
      when ALU_SUB => internal_result <= bit_vector(signed(a) - signed(b));
  
      when ALU_AND => internal_result <= a and b;
      when ALU_OR => internal_result <= a or b;
      when ALU_XOR => internal_result <= a xor b;

      when ALU_SLL => internal_result <= bit_vector(shift_left(unsigned(a), shamt));
      when ALU_SRL => internal_result <= bit_vector(shift_right(unsigned(a), shamt));
      when ALU_SRA => internal_result <= bit_vector(shift_left(signed(a), shamt));

      when ALU_SLT =>
        if signed(a) < signed(b) then
          internal_result <= (0 => '1', others => '0');
        else
          internal_result <= (others => '0');
        end if;
        
      when ALU_SLTU =>
        if unsigned(a) < unsigned(b) then
          internal_result <= (0 => '1', others => '0');
        else
          internal_result <= (others => '0');
        end if;
        
      when others => internal_result <= (others => '0');
    end case;
  end process;
  
  zero <= '1' when internal_result = X"00000000" else '0';
  
  result <= internal_result;
 
end architecture rtl;
