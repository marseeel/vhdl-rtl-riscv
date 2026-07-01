ALU_DIR  = ALU-FILES
COMP_DIR = COMPONENTS-FILES

PACKAGES   = cpu_defs_pack.vhd cpu_defs_pack_body.vhd rtl_components_pack.vhd
COMPONENTS = $(COMP_DIR)/and2.vhd $(COMP_DIR)/or2.vhd $(COMP_DIR)/xor2.vhd $(COMP_DIR)/not1.vhd $(COMP_DIR)/or32.vhd
ALU_FILES  = $(ALU_DIR)/Adder.vhd $(ALU_DIR)/Logic.vhd $(ALU_DIR)/CMP.vhd ALU.vhd
TOP_FILES  = Controller.vhd
TB_FILES   = alu_tb.vhd

VHDL_FILES  = $(PACKAGES) $(COMPONENTS) $(ALU_FILES) $(TOP_FILES) $(TB_FILES)
SYNTH_FILES = $(PACKAGES) $(COMPONENTS) $(ALU_FILES) $(TOP_FILES)

all: sim synth

sim: $(VHDL_FILES)
	ghdl -a $(VHDL_FILES)
	ghdl -e alu_tb
	ghdl -r alu_tb --vcd=wave.vcd

synth: $(SYNTH_FILES)
	ghdl -a $(SYNTH_FILES)
	yosys -m ghdl -p "ghdl Controller; synth_xilinx -top Controller; flatten; write_verilog netlist.v"
clean:
	rm -f *.o *.cf wave.vcd netlist.json netlist.v netlist.svg