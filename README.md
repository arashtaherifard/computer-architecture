# Computer Architecture

Verilog coursework from the **Computer Architecture** course at the **University of Tehran**.

This repository currently contains the two assignments that are available from the course archive:

- **CA2** — non-pipelined RISC-V processor implementation.
- **CA4** — pipelined RISC-V processor with forwarding and hazard handling.

## Repository Status

Only **CA2 and CA4** are currently available.

**CA1 and CA3 are not included yet.** They will be added through later commits if the original coursework is recovered.

## CA2 — RISC-V Processor

CA2 implements a RISC-V-style processor with components including:

- program counter
- instruction memory
- register file
- ALU and ALU controller
- opcode decoder
- immediate extension
- branch and jump control
- data memory
- datapath and controller
- multiplexers and adders
- top-level processor
- testbench

The assignment also contains the `findMax` program and its instruction-memory representation.

See `CA2/README.md`.

## CA4 — Pipelined RISC-V Processor

CA4 extends the design to a five-stage pipelined architecture with:

- instruction fetch
- instruction decode
- execute
- memory
- write back
- IF/ID, ID/EX, EX/MEM, and MEM/WB pipeline registers
- data forwarding
- load-use hazard detection
- stalls and flushes
- branch and jump handling
- controller/datapath separation
- instruction and data memories
- testbench

See `CA4/README.md`.

## Building

Both assignments can be compiled with Icarus Verilog.

Run:

    make check

Individual builds:

    make ca2
    make ca4

Generated simulation binaries are written to `build/` and are ignored by Git.

## Technologies

- Verilog
- RISC-V
- Computer Architecture
- Digital Design
- Icarus Verilog

## Portfolio Note

The source files are intentionally preserved close to their original coursework versions.

Editor settings, macOS metadata, backup files, archives, generated simulation artifacts, and unrelated working files have been excluded.

This is currently a partial course archive and can be extended when CA1 and CA3 become available.
