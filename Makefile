VHDLC      = ghdl
GTKWAVE    = gtkwave

WORK_DIR   = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = cpu_test_tle

ROOT_DIR     = ./
ROOT        := $(wildcard $(ROOT_DIR)/*.vhd)
SOURCES     := $(wildcard $(ROOT_DIR)/*/*.vhd)

VHDL_FILES  = $(ROOT) $(SOURCES)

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
