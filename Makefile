# Builds each RISC-V assembly file (*.s) into a flat binary (*.bin).
#
#   make EMU_DIR=...       build every .s file
#   make run EMU_DIR=...   build PROG (default day1-dusty-shed), run it, delete its outputs
#   make clean             delete build outputs
#
# Pipeline for each file:
#   foo.s --(as)--> foo.o --(ld)--> foo.elf --(objcopy)--> foo.bin

# Toolchain
AS      = riscv64-unknown-elf-as
LD      = riscv64-unknown-elf-ld
OBJCOPY = riscv64-unknown-elf-objcopy

# Target architecture: RV32I with the ilp32 ABI (32-bit int/long/pointer)
ARCH    = -march=rv32i -mabi=ilp32

# EMU_DIR: the emulator's source folder (the one containing core/RiscJive.class).
# There is no default, so pass it in:
#   make EMU_DIR=/path/to/risc-jive/src
#   make run EMU_DIR=/path/to/risc-jive/src

# Linker script that places code at 0x0 and defines the RAM region
LDSCRIPT ?= $(if $(EMU_DIR),$(EMU_DIR)/testprograms/link.ld)

# Stop with a readable message if a variable is empty: $(call require,NAME)
require = $(if $($(1)),,$(error $(1) is not set. Usage: make run EMU_DIR=/path/to/risc-jive/src))

# Program to run with "make run" (name without .s/.bin)
PROG ?= day1-dusty-shed

# Source files and the binaries they produce
SOURCES := $(wildcard *.s)
BINARIES := $(SOURCES:.s=.bin)

.PHONY: all run clean

all: $(BINARIES)

# input.txt is pulled into the program by .incbin, so rebuild when it changes
day1-dusty-shed.o: input.txt

# Assemble: foo.s -> foo.o
%.o: %.s
	$(AS) $(ARCH) -o $@ $<

# Link: foo.o -> foo.elf
%.elf: %.o
	$(call require,LDSCRIPT)
	$(LD) -m elf32lriscv -T $(LDSCRIPT) --no-relax -o $@ $<

# Convert: foo.elf -> foo.bin (raw bytes, no ELF headers)
%.bin: %.elf
	$(OBJCOPY) -O binary $< $@

# Run the emulator on PROG.bin (abspath lets us cd into the emulator folder),
# then delete PROG's build outputs, keeping the emulator's exit status
run: $(PROG).bin
	$(call require,EMU_DIR)
	cd $(EMU_DIR) && java core.RiscJive $(abspath $(PROG).bin); \
	status=$$?; \
	rm -f $(addprefix $(CURDIR)/$(PROG),.o .elf .bin); \
	exit $$status

clean:
	rm -f *.o *.elf *.bin
