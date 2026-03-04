# ALU

Arithmetic Logic Unit (ALU) implemented in **VHDL** and designed for **Basys3 FPGA**.  
This project demonstrates how fundamental arithmetic and logical operations of a processor can be implemented using digital hardware design.

---

## Features

The ALU supports the following operations.

### Arithmetic Operations
- Addition
- Subtraction
- Increment
- Decrement
- Negation
- Multiplication
- Division

### Logical Operations
- AND
- OR
- NOT
- Logical Left Rotate
- Logical Right Rotate

---

## Architecture

The design follows a modular architecture composed of several components:

- **Arithmetic Unit** – handles addition, subtraction, increment, decrement and negation  
- **Logic Unit** – performs logical operations such as AND, OR, NOT and rotations  
- **Multiplication Circuit** – implements the Shift-and-Add multiplication algorithm  
- **Division Circuit** – implements the Restoring Division algorithm  
- **Control Unit** – generates control signals and coordinates operations  
- **Accumulator Register** – stores the first operand and operation results  
- **Second Operand Register** – stores the second operand  
- **Flag Register** – stores status flags (zero, carry, overflow, sign, divide-by-zero)

---

## Technologies Used

- VHDL
- FPGA Design
- Basys3 (Artix-7 FPGA)
- Digital Logic Design

---

## Simulation and Testing

The ALU was verified through simulation test cases, including:

- Addition with overflow
- Operations with negative numbers
- Bit rotation operations
- Multiplication with zero
- Division by zero

These simulations ensure correct functionality of arithmetic and logical operations.

---

## Test Cases

The following test cases were used to verify the correctness of the ALU operations.

| Operation | Operand A | Operand B | Expected Result | Notes |
|----------|-----------|-----------|----------------|------|
| Addition | 5 | 3 | 8 | Basic addition |
| Addition | 2147483647 | 1 | Overflow | Overflow detection |
| Subtraction | 10 | 4 | 6 | Basic subtraction |
| Subtraction | 5 | 10 | -5 | Negative result |
| AND | 1010 | 1100 | 1000 | Bitwise AND |
| OR | 1010 | 1100 | 1110 | Bitwise OR |
| NOT | 1010 | - | 0101 | Bitwise NOT |
| Left Rotate | 1001 | - | 0011 | Bit rotation |
| Multiplication | 5 | 3 | 15 | Shift-and-add algorithm |
| Division | 10 | 2 | 5 | Restoring division |
| Division | 10 | 0 | Error | Division by zero |

## Purpose

The purpose of this project is to demonstrate how the core computational component of a CPU, the Arithmetic Logic Unit, can be implemented at the hardware level using VHDL and digital circuit design.

