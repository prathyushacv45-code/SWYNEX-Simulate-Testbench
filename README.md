SWYNEX – Task 3: Simulate Testbench

Project Overview

This project is part of the SWYNEX VLSI Design Internship.

The objective is to simulate testbench cases and compare expected outputs with observed outputs using Verilog.

Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- GitHub

Project Files

- "design.v" – Digital controller design.
- "testbench.v" – Testbench for simulation.
- "validation_results.csv" – Validation test records.
- "task3_simulation_evidence.png" – Simulation evidence.

Design Logic

The output is HIGH only when:

- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

Boolean expression:

"output_y = (~reset) & enable & input_a & input_b"

Simulation Procedure

1. Open EDA Playground.
2. Select SystemVerilog and Icarus Verilog.
3. Add the design and testbench files.
4. Run the simulation.
5. Compare expected and observed outputs.

Validation

Three validation categories are recorded:

- Normal input
- Missing or empty input
- Constraint violation

Tests are marked PASS only when supported by observed evidence. Missing and invalid input cases remain pending until separately tested.

Assumptions and Limitations

- Reset is assumed active HIGH.
- Enable is assumed active HIGH.
- Inputs are binary.
- The design uses combinational logic.
- No clock input is included.
- Missing and invalid input handling requires separate validation.

Conclusion

The testbench is used to verify the digital controller by comparing expected and observed simulation outputs. 
## Additional Validation Notes

- All 16 binary input combinations passed simulation.
- Unknown input propagation was tested using Verilog X values.
- Missing CSV input and invalid binary CSV input are documented as data-quality checks.
- These two data-quality checks require separate validation evidence and are not claimed as completed Verilog simulation tests.
