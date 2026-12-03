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

## 6. 4:1 Multiplexer (MUX)

### Description
A 4:1 Multiplexer is a combinational logic circuit that selects one of four input signals and forwards it to a single output based on two select lines.

### Truth Table

| S1 | S0 | I0 | I1 | I2 | I3 | Y |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | X | X | X | 0 |
| 0 | 0 | 1 | X | X | X | 1 |
| 0 | 1 | X | 0 | X | X | 0 |
| 0 | 1 | X | 1 | X | X | 1 |
| 1 | 0 | X | X | 0 | X | 0 |
| 1 | 0 | X | X | 1 | X | 1 |
| 1 | 1 | X | X | X | 0 | 0 |
| 1 | 1 | X | X | X | 1 | 1 |

### Boolean Expressions
- Y = (~S1 & ~S0 & I0) | (~S1 & S0 & I1) | (S1 & ~S0 & I2) | (S1 & S0 & I3)

### Verilog File
`mux_4to1.v`

## 7. 1:4 Demultiplexer (DEMUX)

### Description
A 1:4 Demultiplexer is a combinational logic circuit that takes one data input and routes it to one of four output lines based on two select lines.

### Truth Table

| S1 | S0 | D | Y3 | Y2 | Y1 | Y0 |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 |

### Boolean Expressions
- Y0 = D & ~S1 & ~S0
- Y1 = D & ~S1 & S0
- Y2 = D & S1 & ~S0
- Y3 = D & S1 & S0

### Verilog File
`demux_1to4.v`

## 8. 2:4 Decoder

### Description
A 2:4 Decoder is a combinational logic circuit that converts two binary input bits into four output lines. For each input combination, exactly one output is activated.

### Truth Table

| A1 | A0 | Y3 | Y2 | Y1 | Y0 |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 |

### Boolean Expressions
- Y0 = ~A1 & ~A0
- Y1 = ~A1 & A0
- Y2 = A1 & ~A0
- Y3 = A1 & A0

### Verilog File
`decoder_2to4.v`

## 9. 3:8 Decoder

### Description
A 3:8 Decoder is a combinational logic circuit that converts three binary input bits into eight output lines. For each input combination, exactly one output is activated.

### Truth Table

| A2 | A1 | A0 | Y7 | Y6 | Y5 | Y4 | Y3 | Y2 | Y1 | Y0 |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Boolean Expressions
- Y0 = ~A2 & ~A1 & ~A0
- Y1 = ~A2 & ~A1 & A0
- Y2 = ~A2 & A1 & ~A0
- Y3 = ~A2 & A1 & A0
- Y4 = A2 & ~A1 & ~A0
- Y5 = A2 & ~A1 & A0
- Y6 = A2 & A1 & ~A0
- Y7 = A2 & A1 & A0

### Verilog File
`decoder_3to8.v`
