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

end rtl_components;