# Advent of Code 2026, Day 1 in RISC-V Assembly

This is me trying to solve day 1 of [Advent of Code 2026](https://adventofcode.com/2026) with bare-metal RISC-V (RV32I) assembly.

## Running it

Building requires the `riscv64-unknown-elf` toolchain. Put your puzzle input in `input.txt`.

My emulator, RiscJive, is not required. If you have an actual RISC-V CPU, build with a linker script for your hardware (it must define `_stack_top`) and load the resulting `.bin` onto it:

```sh
make LDSCRIPT=/path/to/link.ld
```

To use the emulator instead (also needs Java):

```sh
make run EMU_DIR=/path/to/risc-jive/src
```

## AI use

- **Assembly:** no AI code was used. It was coded completely by hand.
- **Makefile:** AI generated.
- **This readme:** a combination of both.
