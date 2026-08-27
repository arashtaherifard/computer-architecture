IVERILOG ?= iverilog
IVERILOG_FLAGS ?= -g2012

BUILD_DIR := build

.PHONY: all check ca2 ca4 clean

all: check

check: ca2 ca4

ca2:
	mkdir -p $(BUILD_DIR)
	cd CA2 && $(IVERILOG) $(IVERILOG_FLAGS) -s TB -o ../$(BUILD_DIR)/ca2_sim *.v

ca4:
	mkdir -p $(BUILD_DIR)
	cd CA4 && $(IVERILOG) $(IVERILOG_FLAGS) -s TB -o ../$(BUILD_DIR)/ca4_sim *.v

clean:
	rm -rf $(BUILD_DIR)
