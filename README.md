# SWYNEX Task 2: Write Verilog (simulated digital controller)

All data is synthetic practice data.

## Logic
`out = ~reset & enable & input_a & input_b`

## Files
- `src/controller.v`: synthesizable module
- `tb/tb_controller.v`: self-checking testbench that reads the CSV
- `data/`: original supplied input, unchanged
- `results/`: simulation log, validation table, synthesis log, waveform

## Workflow
practice-data.csv -> logic rule -> controller.v -> testbench -> log -> Yosys synthesis

## Run (from this folder)
Tools: Icarus Verilog 12.0, Yosys 0.33.

    sh run.sh
    yosys -p "read_verilog src/controller.v; synth -top controller; stat"

## Results
19/19 checks passed: all 16 supplied rows and 3 synthetic cases (X1 to X3).
Yosys reported 0 problems and 3 cells, with no latches or flip-flops.
Also simulated in Vivado 2024.1 (XSim, behavioral): 19 passed, 0 failed.

## Assumptions and decisions
- No previous task output was available, so the baseline was rebuilt from the CSV.
- The data has no clock field, so the design is combinational.
- `reset` is active high and forces the output to 0.
- Valid inputs are 0 or 1.

## Limitations
- Invalid or missing inputs are not detected. They can propagate as `x` in simulation
  (unless another input, such as reset=1, forces 0). Real hardware would read 0 or 1.
- No state, timing analysis or FPGA test.
