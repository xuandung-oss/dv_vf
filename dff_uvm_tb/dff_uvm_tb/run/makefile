# =========================================================
# Makefile for DFF UVM Testbench (QuestaSim)
# Sử dụng Package để quản lý compile order
# =========================================================

# Tools
VLOG = vlog
VSIM = vsim

# Directories
WORK_DIR = work
RTL_DIR  = ../rtl
TB_DIR   = ../tb
SEQ_DIR  = ../sequence
TEST_DIR = ../test

# UVM Config
UVM_HOME  = /cadtools/mentor/Questa_10.6b/questasim/verilog_src/uvm-1.1c
UVM_INC   = +incdir+$(UVM_HOME)/src
UVM_PKG   = $(UVM_HOME)/src/uvm_pkg.sv

# Files - Package-based organization
RTL_FILES = $(RTL_DIR)/rtl_dff.sv
IF_FILES  = $(TB_DIR)/interface.sv
TB_PKG    = $(TB_DIR)/dff_tb_pkg.sv
SEQ_PKG   = $(SEQ_DIR)/dff_seq_pkg.sv
TEST_PKG  = $(TEST_DIR)/dff_test_pkg.sv
TOP_FILE  = $(TB_DIR)/top.sv

# Testname
TEST_NAME ?= dff_base_test
TOP_MODULE = dff_tb_top

# All test names
ALL_TESTS = dff_base_test dff_reset_test dff_all_ones_test dff_all_zeros_test dff_alternating_test dff_reset_stress_test

# =========================================================
# Targets
# =========================================================
UVM_FLAGS = +define+UVM_NO_DPI
.PHONY: all clean compile run gui run_all

all: clean compile run

clean:
	rm -rf $(WORK_DIR) transcript vsim.wlf *.log *.ini

compile:
	vlib $(WORK_DIR)
	vmap work $(WORK_DIR)
	# 1. Compile UVM Package
	$(VLOG) -sv $(UVM_INC) +define+UVM_NO_DPI $(UVM_PKG)
	# 2. Compile Interface (must be before packages that use virtual interface)
	$(VLOG) -sv $(UVM_INC) $(IF_FILES)
	# 3. Compile TB Package (transaction, sequencer, driver, monitor, scoreboard, agent, env)
	$(VLOG) -sv $(UVM_INC) +incdir+$(TB_DIR) $(TB_PKG)
	# 4. Compile Sequence Package (depends on TB pkg)
	$(VLOG) -sv $(UVM_INC) +incdir+$(SEQ_DIR) $(SEQ_PKG)
	# 5. Compile Test Package (depends on TB pkg + Seq pkg)
	$(VLOG) -sv $(UVM_INC) +incdir+$(TEST_DIR) $(TEST_PKG)
	# 6. Compile RTL
	$(VLOG) -sv $(RTL_FILES)
	# 7. Compile Top module
	$(VLOG) -sv $(UVM_INC) $(TOP_FILE)

run:
	$(VSIM) -c -do "run -all; quit" \
	-L $(WORK_DIR) \
	+UVM_TESTNAME=$(TEST_NAME) \
	$(TOP_MODULE)

gui:
	$(VSIM) -do "add wave -r /*; run -all" \
	-L $(WORK_DIR) \
	+UVM_TESTNAME=$(TEST_NAME) \
	$(TOP_MODULE)

run_all: compile
	@echo "=========================================="
	@echo "  Running ALL DFF Tests"
	@echo "=========================================="
	@for test in $(ALL_TESTS); do \
		echo ""; \
		echo "=========================================="; \
		echo "  Running: $$test"; \
		echo "=========================================="; \
		$(VSIM) -c -do "run -all; quit" \
		-L $(WORK_DIR) \
		+UVM_TESTNAME=$$test \
		$(TOP_MODULE); \
	done
	@echo ""
	@echo "=========================================="
	@echo "  ALL TESTS COMPLETED"
	@echo "=========================================="
