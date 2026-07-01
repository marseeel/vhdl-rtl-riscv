VHDLC      = ghdl
GTKWAVE    = gtkwave

WORK_DIR   = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = main_clk

SOURCE_DIR = ../
SOURCES    := $(wildcard $(SOURCE_DIR)/*.vhd)
DEFS_DIR   = ../../defs
DEPENDS    := $(wildcard $(DEFS_DIR)/*.vhd)

clean:
	rm -rf $(WORK_DIR)
	rm -rf $(OUTPUT_DIR)

test: $(SOURCES) $(DEPENDS)
	mkdir -p $(WORK_DIR)
	mkdir -p $(OUTPUT_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(SOURCES) $(DEPENDS)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(EUT)
	$(VHDLC) -r --workdir=$(WORK_DIR) $(EUT) --vcd=$(WAVEFORM)
	$(GTKWAVE) $(WAVEFORM)
