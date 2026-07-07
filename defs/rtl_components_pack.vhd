use WORK.cpu_defs_pack.all;

package rtl_components is
    component and2
        port ( a, b : in bit; y : out bit );
    end component;

    component xor2
        port ( a, b : in bit; y : out bit );
    end component;
    
    component or2
        port ( a, b : in bit; y : out bit );
    end component;
    
    component not1
        port ( a : in bit; y : out bit );
    end component;

    component or32
        port ( d_in : in RegDataType; d_out : out bit );
    end component;

    component mux2
        port (
            a   : in  RegDataType;
            b   : in  RegDataType;
            sel : in  bit;
            y   : out RegDataType
        );
    end component;

end rtl_components;
