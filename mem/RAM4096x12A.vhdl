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

architecture Arch_12DIM of RAM4096x12A is
begin
  bit_storage : process( w_en , addr , data_in ) is
    type mem_type is array 
     (bit, bit, bit, bit, bit, bit, 
      bit, bit, bit, bit, bit, bit) of 
     bit_vector(11 downto 0 );
    variable Mem : mem_type;
    
  begin
    if w_en = '1' then
        Mem(addr(11),addr(10),addr(9),addr(8),
			addr(7),addr(6),addr(5),addr(4),
			addr(3),addr(2),addr(1),addr(0)) := data_in;
    end if;
  
    data_out <= Mem(addr(11),addr(10),addr(9),addr(8),
				addr(7),addr(6),addr(5),addr(4),
				addr(3),addr(2),addr(1),addr(0));
				
   end process bit_storage;
end Arch_12DIM;
