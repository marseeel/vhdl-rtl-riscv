library IEEE;
use IEEE.numeric_bit.all;
use WORK.cpu_defs_pack.all;

entity alu_tb is
end entity alu_tb;

architecture sim of alu_tb is
  signal a_tb      : RegDataType := (others => '0');
  signal b_tb      : RegDataType := (others => '0');
  signal func_tb   : bit_vector(3 downto 0) := "0000";
  signal result_tb : RegDataType;

begin
  dut: entity WORK.alu
    port map (
      a      => a_tb,
      b      => b_tb,
      func   => func_tb,
      result => result_tb
    );

  stimulus: process
  begin
    a_tb    <= bit_vector(to_unsigned(15, 32));
    b_tb    <= bit_vector(to_unsigned(10, 32));
    func_tb <= "0000";
    wait for 20 ns;


    func_tb <= "0001";
    wait for 20 ns;


    func_tb <= "0010";
    wait for 20 ns;

    a_tb    <= bit_vector(to_unsigned(100, 32));
    b_tb    <= bit_vector(to_unsigned(50, 32));
    func_tb <= "0000";
    wait for 20 ns;

    wait; 
  end process;

end architecture sim;
