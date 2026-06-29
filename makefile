WORK_DIR  = work
ALU       = ALU.vhd
ALU_UNIT  = ALU
DEFS      = cpu_defs_pack.vhd
DEFS_BODY = cpu_defs_pack_body.vhd

all: sim synth

sim: $(VHDL_FILES)
	ghdl -a $(TOP_MODULE)
	ghdl -e $(TOP_MODULE)
	ghdl -r $(TOP_MODULE) --vcd=wave.vcd

synth: $(ALU)
	ghdl -a $(DEFS) $(DEFS_BODY) $(ALU)
	yosys -m ghdl -p "ghdl $(ALU_UNIT); flatten; prep -top $(ALU_UNIT); write_json netlist.json; write_verilog netlist.v"
	netlistsvg netlist.json -o netlist.svg
	open netlist.svg

clean:
	rm -f *.o *.cf wave.vcd netlist.json netlist.v netlist.dot netlist.svg $(TB_MODULE)