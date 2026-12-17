.DEFAULT_GOAL := check
PYTHON ?= python3
IVERILOG ?= iverilog
VVP ?= vvp

# Optional per-machine toolchain paths.
-include local.mk

.PHONY: check boundaries test-stm32 sim clean
check: boundaries test-stm32 sim

boundaries:
	$(PYTHON) tools/check_boundaries.py

build:
	mkdir -p $@

build/test_capture_request: stm32/src/capture_request.c stm32/tests/test_capture_request.c stm32/include/capture_request.h | build
	$(CC) $(CFLAGS) -std=c11 -Wall -Wextra -Werror -UNDEBUG -Istm32/include $(filter %.c,$^) -o $@

test-stm32: build/test_capture_request
	./$<

build/capture_trigger.vvp: verilog/rtl/capture_trigger.v verilog/sim/capture_trigger_tb.sv | build
	$(IVERILOG) $(IVERILOG_FLAGS) -Wall -g2012 -s capture_trigger_tb -o $@ $^

sim: build/capture_trigger.vvp
	$(VVP) $(VVP_FLAGS) $<

clean:
	rm -rf build
