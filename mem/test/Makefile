VHDLC			 = ghdl
YOSYS			 = yosys
GTKWAVE    = gtkwave

WORK_DIR	 = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = mem_test_tle

SOURCE_DIR = ../
SOURCES    := $(wildcard $(SOURCE_DIR)/*.vhd)
DEFS_DIR   = ../../defs
DEFS       := $(wildcard $(DEFS_DIR)/*.vhd)
TRACER_DIR = ../../tracer
TRACER     := $(wildcard $(TRACER_DIR)/*.vhd)


TESTBENCH  := $(wildcard *.vhd)

VHDL_FILES = $(SOURCES) $(DEFS) $(TESTBENCH) $(TRACER)

test: $(SOURCES) $(VHDL_FILES)
	mkdir -p $(WORK_DIR)
	mkdir -p $(OUTPUT_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(VHDL_FILES)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(EUT)
	$(VHDLC) -r --workdir=$(WORK_DIR) $(EUT) --vcd=$(WAVEFORM)

clean:
	rm -rf $(WORK_DIR)
	rm -rf $(OUTPUT_DIR)
	rm -f *.o *.cf *.txt
