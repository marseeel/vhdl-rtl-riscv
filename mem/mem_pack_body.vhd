package body mem_pack is 
    impure function init_memory (filename: string) return MemType is
        file f : text open read_mode is filename;
        variable l       : line;
        variable mem     : MemType := (others => (others => '0'));
        variable success : boolean;
        variable v       : BusDataType;
        variable i       : integer := 0;
    begin

       outest: loop 
            exit when endfile (f);
            readline (f, l);
            success := TRUE;
            while success loop
                read (l, v, success);
                if success then
                    mem (i):=v;
                    exit outest when
                        i = 2**MemoryAddrSize -1;
                    i := i+1;
                end if;
            end loop;
        end loop;
        
        return mem;
    end function init_memory;
end package body mem_pack;
