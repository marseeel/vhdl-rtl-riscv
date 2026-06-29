library IEEE;
use IEEE.numeric_bit.all;

configuration cfg_RAM4096x12A_TLE of RAM4096x12A_TLE is
    for TLE
        for 
            TB_INT: RAM4096x12A
                use entity work.RAM4096x12A(Arch_Int);
        end for;
        for
            TB_12D: RAM4096x12A
                use entity work.RAM4096x12A(Arch_12DIM);
        end for;
        for TB_DRIVER: RAM4096x12A_TB
            use entity work.RAM4096x12A_TB(TB);
        end for;
    end for;
end cfg_RAM4096x12A_TLE;