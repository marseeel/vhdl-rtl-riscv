library IEEE;
use IEEE.numeric_bit.all;

entity RAM4096x12A_TLE is
end RAM4096x12A_TLE;

architecture TLE of RAM4096x12A_TLE is
    signal w_en    : bit;
    signal addr    : bit_vector(11 downto 0);
    signal data_in : bit_vector(11 downto 0);
    signal out_int : bit_vector(11 downto 0);
    signal out_12d : bit_vector(11 downto 0);
    
    component RAM4096x12A
        port(
            w_en    : in bit;
            addr    : in bit_vector(11 downto 0);
            data_in : in bit_vector(11 downto 0);
            data_out : out bit_vector(11 downto 0)
            );
    end component;
    
    component RAM4096x12A_TB
        port(
            w_en    : out bit;
            addr    : out bit_vector(11 downto 0);
            data_in : out bit_vector(11 downto 0);
            out_one : in bit_vector(11 downto 0);
            out_two : in bit_vector(11 downto 0)
            );
    end component;
    
begin
    
    TB_INT: RAM4096x12A
        port map (
            w_en     => w_en,
            addr     => addr,
            data_in  => data_in,
            data_out => out_int
        );

    TB_12D: RAM4096x12A
        port map (
            w_en     => w_en,
            addr     => addr,
            data_in  => data_in,
            data_out => out_12d
        );

    TB_DRIVER: RAM4096x12A_TB
        port map (
            w_en    => w_en,
            addr    => addr,
            data_in => data_in,
            out_one => out_int,
            out_two => out_12d
        );

end TLE;