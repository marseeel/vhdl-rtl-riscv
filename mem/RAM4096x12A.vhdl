library IEEE;
use IEEE.numeric_bit.all;

entity RAM4096x12A is
  port(
    w_en      : in bit;
    addr      : in bit_vector(11 downto 0);
    data_in   : in bit_vector(11 downto 0);
    data_out  : out bit_vector(11 downto 0)
  );
end RAM4096x12A;


architecture Arch_Int of RAM4096x12A is
  begin
    process( w_en , addr , data_in )
    type mem_type is array
      (integer range 4095 downto 0) of
      integer range 4095 downto 0 ;
    variable Mem         : mem_type;
    variable Addr_Int    : natural;
    variable Data_In_Int : natural;
    begin
    -- conditional write
    Addr_Int    := to_integer(UNSIGNED(addr));
    Data_In_Int := to_integer(UNSIGNED(data_in));
      if w_en = '1' then
      Mem(Addr_Int) := Data_In_Int;
    end if;
    -- continuous read
    data_out <= bit_vector(to_unsigned(Mem(Addr_Int),12));
  end process;
end Arch_Int;
