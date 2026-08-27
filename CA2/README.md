# CA2 — RISC-V Processor

CA2 implements a non-pipelined RISC-V-style processor in Verilog.

## Main Components

- `Proccesor.v` — top-level processor
- `DP.v` — datapath
- `Controller.v` — controller integration
- `OPCDecoder.v` — opcode decoder and main control generation
- `ALUcontroller.v` — ALU operation decoder
- `branchController.v` — branch and jump control
- `ALU.v` — arithmetic and logic unit
- `RegisterFile.v` — register file
- `PCCounter.v` — program counter
- `InstructionMemory.v` — instruction memory
- `DataMemory.v` — data memory
- `ImmediatExtention.v` — immediate generation
- `Mux2to1.v` and `Mux4to1.v` — multiplexers
- `Adder.v` — adder
- `TB.v` — testbench

Historical filenames such as `Proccesor.v` and `ImmediatExtention.v` are preserved as originally recovered.

## Instruction Formats

The control logic contains paths for several RISC-V instruction formats, including R-type, I-type, S-type, B-type, U-type, and J-type operations.

## findMax Program

- `findMax.mem` is the instruction-memory representation used by the Verilog design.
- `findMax.s` preserves the recovered assembly source.

Some characters in the recovered assembly text are non-standard, so `findMax.mem` is the canonical executable representation used by the model.

## Build

From the repository root:

    make ca2
