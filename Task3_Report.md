SWYNEX – Task 3: Simulate Testbench

Project Overview

This project simulates and verifies a fictional digital controller using Verilog HDL.

Objective

To simulate testbench cases and compare expected outputs with observed outputs.

Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- GitHub

Design Logic

The output becomes HIGH only when:

- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

Boolean expression:

"output_y = (~reset) & enable & input_a & input_b"

Testbench

The testbench checks all 16 binary input combinations.

Validation

- Normal input: simulated.
- Missing input: pending separate validation.
- Constraint violation: pending separate validation.

Assumptions

See "assumptions.txt".

Limitations

The design is combinational and does not include a clock input. Missing and invalid CSV values are not automatically handled by the Verilog module.

Evidence

Simulation evidence is saved separately in the repository.

Data Handling

The supplied practice data is synthetic. The original input is preserved separately from the working copy.
