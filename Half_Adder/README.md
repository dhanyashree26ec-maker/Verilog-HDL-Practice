# Half Adder using Verilog HDL

## 1. Project Overview
A Half Adder is a combinational logic circuit used to perform the addition of two single-bit binary inputs. It produces two outputs: Sum and Carry.

This project implements a Half Adder using Verilog HDL and verifies its functionality through ModelSim simulation and Vivado RTL analysis.

## 2. Objectives
- Understand the working of a Half Adder.
- Implement the logic using Verilog HDL.
- Verify the functionality using a testbench.
- Perform RTL analysis using Xilinx Vivado.

## 3. Logic Design

**Inputs:**
- A – First binary input
- B – Second binary input

**Outputs:**
- Sum – Result of binary addition
- Carry – Carry generated during addition

### Boolean Expressions

- Sum = A XOR B
- Carry = A AND B

## 4. Truth Table

| A | B | Sum | Carry |
|---|---|-----|-------|
| 0 | 0 |  0  |   0   |
| 0 | 1 |  1  |   0   |
| 1 | 0 |  1  |   0   |
| 1 | 1 |  0  |   1   |

## 5. Tools Used

- Verilog HDL – Hardware description
- ModelSim – Functional simulation and waveform verification
- Xilinx Vivado – RTL analysis and synthesis

## 6. Project Files

| File | Description |
|---|---|
| half_adder.v | Verilog design code |
| half_adder_tb.v | Testbench for verification |
| waveform.png | ModelSim simulation waveform |
| Vivado_Results.png | Vivado RTL schematic and design results |

## 7. Simulation Results

The design was simulated using ModelSim with all four possible input combinations.

The output waveforms were verified against the Half Adder truth table.

![ModelSim Waveform](half_adder_waveforms.png)

## 8. Vivado RTL Analysis

The design was analyzed using Xilinx Vivado.

The RTL schematic represents the Half Adder logic using:
- XOR gate for Sum.
- AND gate for Carry.

![Vivado Results](Vivdo_halfadd_results.png)

## 9. Learning Outcomes

- Understood the working of a Half Adder.
- Learned to implement combinational circuits using Verilog HDL.
- Practiced writing and running Verilog testbenches.
- Gained experience in ModelSim simulation and waveform analysis.
- Explored RTL schematic generation using Xilinx Vivado.

## 10. Conclusion

Successfully designed and verified a Half Adder using Verilog HDL. The project helped in understanding basic combinational logic design and the digital design workflow using ModelSim and Vivado.
