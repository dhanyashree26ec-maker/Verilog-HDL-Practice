### 1. Half Adder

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

### 2. Full Adder

### Description

A Full Adder is a combinational logic circuit that adds three single-bit binary inputs: A, B and Carry-in (Cin). It produces two outputs: Sum and Carry-out (Cout).

Inputs and Outputs

- A – First binary input
- B – Second binary input
- Cin – Carry input
- Sum – Sum output
- Cout – Carry output

### Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
0| 0| 0| 0| 0
0| 0| 1| 1| 0
0| 1| 0| 1| 0
0| 1| 1| 0| 1
1| 0| 0| 1| 0
1| 0| 1| 0| 1
1| 1| 0| 0| 1
1| 1| 1| 1| 1

### Boolean Expressions

- Sum = A XOR B XOR Cin
- Cout = AB + Cin(A XOR B)

### Logic Explanation

- XOR gates are used to generate the Sum output.
- The Carry output is generated using AND and OR operations.
- A Full Adder considers the carry input from the previous addition stage.

### Verilog File

"full_adder.v"

### 3. Half Subtractor

### Description

A Half Subtractor is a combinational logic circuit that subtracts one single-bit binary input from another.

### Truth Table

A| B| Difference| Borrow
|---|---|---|---|
0| 0| 0| 0
0| 1| 1| 1
1| 0| 1| 0
1| 1| 0| 0

### Boolean Expressions

- Difference = A ^ B
- Borrow = (~A) & B

### Verilog File

"half_subtractor.v"

## 4. Full Subtractor

### Description
A Full Subtractor is a combinational logic circuit that subtracts two single-bit binary inputs along with a borrow input.

### Truth Table

| A | B | Bin | Difference | Borrow |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

### Boolean Expressions
- Difference = A ^ B ^ Bin
- Borrow = (~A & B) | (~A & Bin) | (B & Bin)

### Verilog File
`full_subtractor.v`

## Circuit Diagrams

![Adder and Subtractor Logic Circuits](Adder%20and%20Subtractor%20Logic%20Circuits.png)

## 5. 2:1 Multiplexer (MUX)

### Description
A 2:1 Multiplexer is a combinational logic circuit that selects one of two input signals and forwards it to the output based on the select line.

### Truth Table

| S | A | B | Y |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

### Boolean Expressions
- Y = (~S & A) | (S & B)

### Verilog File
`mux_2to1.v`
