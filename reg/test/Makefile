VHDLC      = ghdl
GTKWAVE    = gtkwave

WORK_DIR   = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = reg_file_test_tle

SOURCE_DIR  = ../
SOURCES     := $(wildcard $(SOURCE_DIR)/*.vhd)
DEFS_DIR     = ../../defs
ROOT        := $(wildcard $(DEFS_DIR)/*.vhd)
CLOCK_DIR   := ../../clk
CLOCK       := $(wildcard $(CLOCK_DIR)/*.vhd)

TESTBENCH   := $(wildcard *.vhd)

VHDL_FILES  = $(ROOT) $(CLOCK) $(TESTBENCH)

clean:
	rm -rf $(WORK_DIR)
	rm -rf $(OUTPUT_DIR)

test: $(SOURCES) $(VHDL_FILES)
	mkdir -p $(WORK_DIR)
	mkdir -p $(OUTPUT_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(VHDL_FILES)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(EUT)
	$(VHDLC) -r --workdir=$(WORK_DIR) $(EUT) --vcd=$(WAVEFORM)
	$(GTKWAVE) $(WAVEFORM)
