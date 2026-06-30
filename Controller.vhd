library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity Controller is
  port (
    clk     : in  bit;
    reset   : in  bit;
    in_A    : in  RegDataType;
    in_B    : in  RegDataType;
    in_op   : in  bit_vector(3 downto 0);
    out_res : out RegDataType
  );
end entity Controller;

architecture rtl of Controller is
  signal reg_a, reg_b : RegDataType;
  signal reg_op       : bit_vector(3 downto 0);
  signal alu_result   : RegDataType;

begin
  alu_inst: entity WORK.ALU
    port map (
      a      => reg_a,
      b      => reg_b,
      func   => reg_op,
      result => alu_result
    );

  process(clk)
  begin
    if clk = '1' and clk'event then
      if reset = '1' then
        reg_op  <= "0000";
      else
        reg_a  <= in_A;
        reg_b  <= in_B;
        reg_op <= in_op;
        
        out_res <= alu_result;
      end if;
    end if;
  end process;

end architecture rtl;