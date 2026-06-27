library IEEE;
use IEEE.numeric_bit.all;

use WORK.cpu_defs_pack.all;

entity RegisterFile is
  port (
    clk      : in  bit;
    rst      : in  bit;
    we       : in  bit;                   
    rd1_addr : in  RegAddrType;            
    rd2_addr : in  RegAddrType;            
    wr_addr  : in  RegAddrType;            
    wr_data  : in  RegDataType;            
    rd1_data : out RegDataType;            
    rd2_data : out RegDataType             
  );
end entity RegisterFile;

architecture rtl of RegisterFile is
  signal registers : RegType;
begin

  process(clk, rst)
  begin
    if rst = '1' then
      registers <= (others => (others => '0'));
      
    elsif clk'event and clk = '1' then
      if we = '1' then
        if to_integer(unsigned(wr_addr)) /= 0 then
          registers(to_integer(unsigned(wr_addr))) <= wr_data;
        end if;
      end if;
    end if;
  end process;

  process(rd1_addr, rd2_addr, registers)
  begin
    if to_integer(unsigned(rd1_addr)) = 0 then
      rd1_data <= (others => '0');
    else
      rd1_data <= registers(to_integer(unsigned(rd1_addr)));
    end if;

    if to_integer(unsigned(rd2_addr)) = 0 then
      rd2_data <= (others => '0');
    else
      rd2_data <= registers(to_integer(unsigned(rd2_addr)));
    end if;
  end process;

end architecture rtl;