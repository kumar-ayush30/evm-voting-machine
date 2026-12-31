# EVM Voting Machine (Verilog)

A four-candidate electronic voting machine implemented in Verilog using an
FSMD (finite-state machine with datapath) architecture. The controller is a
four-state FSM; the datapath captures the candidate, increments that
candidate's vote counter, and selects a count for display. ModelSim is used
for compilation and simulation.

## Design files

| File | Description |
| --- | --- |
| `controller.v` | Four-state controller: IDLE, CAPTURE, COUNT_VOTE, and COMPLETE. |
| `evm_datapath.v` | Candidate register, vote-enable logic, four counters, and result selection. |
| `vote_counter.v` | 8-bit counter with a maximum value of 255. |
| `decoder_2to4.v` | Converts a 2-bit candidate code into a one-hot counter enable. |
| `mux_4to1_2bit.v` | 4-to-1, 2-bit multiplexer. |
| `mux_4to1_8bit.v` | 4-to-1, 8-bit result multiplexer. |
| `evm_tb.v` | Testbench for vote capture, counts, result selection, saturation, and reset. |

Candidate codes `00`, `01`, `10`, and `11` select candidates 1 through 4.
Each asserted `start` request captures the candidate and processes one vote.
The `done` output pulses when the transaction completes. Counters saturate at
255 and do not wrap.

## Run in ModelSim

Open the ModelSim Transcript in the project directory and run:

```tcl
vlib work
vlog controller.v vote_counter.v decoder_2to4.v mux_4to1_2bit.v mux_4to1_8bit.v evm_datapath.v evm_tb.v
vsim -c evm_tb -do "run -all; quit -f"
```

The testbench prints a `PASS` message when its checks succeed.

## Design and simulation screenshots

### ModelSim waveform
![ModelSim waveform](images/modelsim-waveform.png)

### Datapath architecture
![EVM datapath architecture](images/evm-datapath-architecture.png)

### Testbench block diagram
![EVM testbench block diagram](images/evm-testbench-block-diagram.png)

### ModelSim transcript
![ModelSim transcript](images/modelsim-transcript.png)
