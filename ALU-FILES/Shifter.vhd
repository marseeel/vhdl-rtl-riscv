library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use WORK.cpu_defs_pack.all;
use WORK.rtl_components.all;

entity shifter is
    Port (
        input : in RegDataType;
        shamt : in bit_vector(4 downto 0);
        logical_left_shift : out RegDataType;
        logical_right_shift : out RegDataType;
        arithmetic_right_shift : out RegDataType
     );
end shifter;

architecture RTL of shifter is

    -- functions that shift the input by a number left or right
    function shift_left_logical(
        input : RegDataType; 
        shift_stage : integer
        ) return RegDataType is
	begin
		case shift_stage is
		      
		  when 0 =>
		      return input(RegDataSize-2 downto 0) & '0';    
		  when 1 =>
		      return input(RegDataSize-3 downto 0) & "00";
		  when 2 =>
		      return input(RegDataSize-5 downto 0) & "0000";
		  when 3 =>
		      return input(RegDataSize-9 downto 0) & "00000000";
		  when 4 =>
		      return input(RegDataSize-17 downto 0) & "0000000000000000";      
		  when others =>
		      return input;
		end case;
	end function;
    
    function shift_right_logical(
        input : RegDataType; 
        shift_stage : integer
    ) return RegDataType is
	begin
		case shift_stage is    
		  when 0 =>
		      return '0' & input(RegDataSize-1 downto 1);
		  when 1 =>
		      return "00" & input(RegDataSize-1 downto 2);
		  when 2 =>
		      return "0000" & input(RegDataSize-1 downto 4);
		  when 3 =>
		      return "00000000" & input(RegDataSize-1 downto 8);
		  when 4 =>
		      return "0000000000000000" & input(RegDataSize-1 downto 16);      
		  when others =>
		      return input;	  
		end case;
	end function;
    
    function shift_right_arithmetic(
        input : RegDataType; 
        shift_stage : integer;
        sign: bit    
    ) return RegDataType is
	begin
		case shift_stage is
		   when 0 =>
		      return sign & input(RegDataSize-1 downto 1);
		  when 1 =>
		      return (1 downto 0 => sign) & input(RegDataSize-1 downto 2);
		  when 2 =>
		      return (3 downto 0 => sign) & input(RegDataSize-1 downto 4);
		  when 3 =>
		      return (7 downto 0 => sign) & input(RegDataSize-1 downto 8);
		  when 4 =>
		      return (15 downto 0 => sign) & input(RegDataSize-1 downto 16);     
		  when others =>
		     return input;
		end case;
	end function;
    
    -- some typedefs for signals in between generates
    type buffer_array is array (0 to 5) of RegDataType;
    type buffer_array_mux is array (0 to 4) of RegDataType;
    
    -- signals 
    signal left_buffer : buffer_array;
    signal right_logical_buffer : buffer_array;
    signal right_arithmetic_buffer : buffer_array; 
    
    signal left_buffer_mux : buffer_array_mux;
    signal right_logical_buffer_mux : buffer_array_mux;
    signal right_arithmetic_buffer_mux : buffer_array_mux;    

begin
    
     -- buffer initialize
     left_buffer(0) <=  input;
     right_logical_buffer(0) <=  input;
     right_arithmetic_buffer(0) <=  input;
     
        -- shift left
     -- generate statement to barrel shift the input left
     left_shift_gen : for i in 0 to 4 generate
     begin
     
            --shift
        left_buffer_mux(i) <= shift_left_logical(left_buffer(i), i);
        
            --choose
        m1 : mux2 port map(
                      a => left_buffer(i), 
                      b => left_buffer_mux(i), 
                      sel => shamt(i), 
                      y => left_buffer(i + 1)
                      );  
     end generate;
     
        -- shift right logical
     -- generate statement to barrel shift the input right logically
    right_shift_logical_gen : for i in 0 to 4 generate
    begin
     
            --shift
        right_logical_buffer_mux(i) <= shift_right_logical(right_logical_buffer(i), i);
        
            --choose
        m2 : mux2 port map(
                      a => right_logical_buffer(i), 
                      b => right_logical_buffer_mux(i), 
                      sel => shamt(i), 
                      y => right_logical_buffer(i + 1)
                      );  
     
     end generate;
     
     -- shift right arithmetic
     -- generate statement to barrel shift the input right arithmetically
    right_shift_arithmetic_gen : for i in 0 to 4 generate
     begin
        
        right_arithmetic_buffer_mux(i) <= shift_right_arithmetic(
            right_arithmetic_buffer(i),
            i,
            input(RegDataSize-1)
        );
        
        m3 : mux2 port map(
                      a => right_arithmetic_buffer(i), 
                      b => right_arithmetic_buffer_mux(i), 
                      sel => shamt(i), 
                      y => right_arithmetic_buffer(i + 1)
        );
     
     end generate;
     
        -- final outputs
    logical_left_shift     <= left_buffer(5);
    logical_right_shift    <= right_logical_buffer(5);
    arithmetic_right_shift <= right_arithmetic_buffer(5);
     
end RTL;