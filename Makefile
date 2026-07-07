VHDLC      = ghdl
GTKWAVE    = gtkwave

WORK_DIR   = work
OUTPUT_DIR = out
WAVEFORM   = $(OUTPUT_DIR)/out.vcd
EUT        = cpu_test_tle

ASSEMBLER_DIR = assembler
VENV_DIR		  = $(ASSEMBLER_DIR)/venv
PYTHON				= $(VENV_DIR)/bin/python3
PIP						= $(VENV_DIR)/bin/pip
ASSEMBLER     = $(ASSEMBLER_DIR)/src/rvi.py
MEM_FILE			= program_memory.b
MEM_DUMP      = $(OUTPUT_DIR)/mem_dump.txt

ROOT_DIR     = ./
ROOT        := $(wildcard $(ROOT_DIR)/*.vhd)
SOURCES     := $(wildcard $(ROOT_DIR)/*/*.vhd)

TEST_DIR  		 := tests/instructions
TEST_SUB			 := $(wildcard $(TEST_DIR)/*)
TEST_INSTR_DIR := $(wildcard $(TEST_SUB)/*)
TEST_MEMDUMPS  := $(shell find $(TEST_INSTR_DIR) -name '*.asm')

VHDL_FILES  = $(ROOT) $(SOURCES)

$(WORK_DIR):
	mkdir -p $(WORK_DIR)

$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

$(ASSEMBLER_DIR):
	git submodule init
	git submodule update

$(PYTHON): $(ASSEMBLER_DIR)
	mkdir -p $(VENV_DIR)
	python3 -m venv $(VENV_DIR)
	$(PIP) install ply

clean-venv:
	rm -rf $(VENV_DIR)

clean:
	rm -rf $(WORK_DIR)
	rm -rf $(OUTPUT_DIR)
	rm -f netlist.json netlist.svg

cpu: $(SOURCES) $(VHDL_FILES) $(WORK_DIR) $(OUTPUT_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(VHDL_FILES)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(EUT)

run: cpu
	$(VHDLC) -r --workdir=$(WORK_DIR) $(EUT) --vcd=$(WAVEFORM)

vcd: run
	$(GTKWAVE) $(WAVEFORM)

SYNTH_TOP    = cpu

yosys: $(VHDL_FILES) $(WORK_DIR)
	$(VHDLC) -i --workdir=$(WORK_DIR) $(VHDL_FILES)
	$(VHDLC) -m --workdir=$(WORK_DIR) $(SYNTH_TOP)
	yosys -m ghdl -p 'ghdl --latches --workdir=$(WORK_DIR) $(SYNTH_TOP); prep -top $(SYNTH_TOP); write_json netlist.json'
	netlistsvg netlist.json -o netlist.svg

%.asm: FORCE $(PYTHON)
	$(PYTHON) $(ASSEMBLER_DIR)/src/rvi.py $@ -o $(MEM_FILE)

%.memdump: FORCE $(PYTHON) $(CPU) $($@:.memdump=.asm) run
	cmp -b $@ $(MEM_DUMP)
	echo "Test $@ passed"

test: $(TEST_MEMDUMPS)

FORCE: ;
