# SWYNEX VLSI Internship — Task 3: Simulate Testbench

## Logic and assumptions
The supplied data implies `output_y = ~reset & enable & input_a & input_b`. RTL assumes active-high synchronous reset sampled at the rising edge. The testbench uses a 10 ns clock period for convenience; the source data does not specify a frequency.

## Files
- `digital_controller.v`: controller RTL.
- `tb_digital_controller.v`: testbench drives all 16 supplied practice records and compares output.
- `original-*.csv`: copies of supplied source data.
- `validation-results.csv`: validation template results/status.

## Run in Vivado
Add `digital_controller.v` as a Design Source and `tb_digital_controller.v` as a Simulation Source. Set `tb_digital_controller` as simulation top, then select Run Simulation > Run Behavioral Simulation. Check console for per-case PASS/FAIL and `SUMMARY: PASS=16 FAIL=0`. Save a real screenshot of the waveform and console.

## Validation limitations
T01 is pending until an actual HDL simulator run. Missing CSV values and non-binary values such as 2 must be rejected before driving 1-bit RTL ports; they cannot be represented as ordinary 1-bit input vectors. These are documented pre-simulation checks, not claimed HDL simulation passes.
