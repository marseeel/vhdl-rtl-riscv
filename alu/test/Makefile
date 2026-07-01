VHDLC			 = ghdl
YOSYS			 = yosys
GTKWAVE    = gtkwave

WORK_DIR	 = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = alu_tb
SE         = alu_controller

SOURCE_DIR = ../
SOURCES    := $(wildcard $(SOURCE_DIR)/*.vhd)
DEFS_DIR   = ../../defs
DEFS       := $(wildcard $(DEFS_DIR)/*.vhd)
COMPS_DIR  = ../../components
COMPS			 := $(wildcard $(COMPS_DIR)/*.vhd)

TESTBENCH  := $(wildcard *.vhd)

VHDL_FILES = $(SOURCES) $(DEFS) $(COMPS) $(TESTBENCH)


#PACKAGES   = cpu_defs_pack.vhd cpu_defs_pack_body.vhd rtl_components_pack.vhd
#COMPONENTS = $(COMP_DIR)/and2.vhd $(COMP_DIR)/or2.vhd $(COMP_DIR)/xor2.vhd $(COMP_DIR)/not1.vhd $(COMP_DIR)/or32.vhd
#ALU_FILES  = $(ALU_DIR)/Adder.vhd $(ALU_DIR)/Logic.vhd $(ALU_DIR)/CMP.vhd ALU.vhd
#TOP_FILES  = Controller.vhd
#TB_FILES   = alu_tb.vhd

#VHDL_FILES  = $(PACKAGES) $(COMPONENTS) $(ALU_FILES) $(TOP_FILES) $(TB_FILES)
SYNTH_FILES = $(SOURCES) $(DEFS) $(COMPS)
#
#all: sim synth
#
#sim: $(VHDL_FILES)
#	ghdl -a $(VHDL_FILES)
#	ghdl -e alu_tb
#	ghdl -r alu_tb --vcd=wave.vcd

test: $(SOURCES) $(VHDL_FILES)
	mkdir -p $(WORK_DIR)
	mkdir -p $(OUTPUT_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(VHDL_FILES)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(EUT)
	$(VHDLC) -r --workdir=$(WORK_DIR) $(EUT) --vcd=$(WAVEFORM)
	$(GTKWAVE) $(WAVEFORM)

synth: $(SYNTH_FILES)
	$(VHDLC) -a $(SYNTH_FILES)
	yosys -m ghdl -p "ghdl $(SE); synth_xilinx -top $(SE); flatten; write_verilog $(OUTPUT_DIR)/netlist.v"

clean:
	rm -rf $(WORK_DIR)
	rm -rf $(OUTPUT_DIR)
	rm -f *.o *.cf wave.vcd netlist.json netlist.v netlist.svg
