# CA4 — Pipelined RISC-V Processor

CA4 implements a pipelined RISC-V processor in Verilog.

The architecture introduces explicit pipeline stages together with forwarding, stalling, flushing, and hazard management.

## Pipeline Stages

1. Instruction Fetch (IF)
2. Instruction Decode (ID)
3. Execute (EX)
4. Memory (MEM)
5. Write Back (WB)

Pipeline state is transferred through:

- `RegIF_ID.v`
- `RegID_EX.v`
- `RegEX_Mem.v`
- `RegMEM_Wb.v`

## Hazard Handling

`HazardUnit.v` handles:

- ALU-operand forwarding
- forwarding from later pipeline stages
- load-use hazard detection
- fetch stalls
- decode stalls
- decode flushing
- execute flushing

Control-flow changes can also flush pipeline state.

## Main Components

- `RISC_V.v`
- `RISC_V_Datapath.v`
- `RISC_V_Controller.v`
- `MainController.v`
- `ALU_Controller.v`
- `HazardUnit.v`
- `BranchController.v`
- `RegisterFile.v`
- `InstructionMemory.v`
- `DataMemory.v`
- `ALU.v`
- `ImmediateExtend.v`
- `Register.v`
- pipeline-register modules
- multiplexers
- adder
- `TestBench.v`

## Memory Images

- `instructions.mem` — instruction-memory contents
- `data.mem` — initial data-memory contents

## Build

From the repository root:

    make ca4
