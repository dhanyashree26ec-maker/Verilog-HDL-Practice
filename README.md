## 1. Half Adder

### Description
A Half Adder is a combinational logic circuit
that adds two single-bit binary inputs.

### Truth Table

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

### Boolean Expressions
- Sum = A ^ B
- Carry = A & B

### Verilog File
`half_adder.v`
