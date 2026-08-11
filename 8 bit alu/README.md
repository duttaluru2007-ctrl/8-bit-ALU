# 8-Bit ALU Using Verilog

## 📌 Project Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU performs different arithmetic and logical operations on two 8-bit input operands based on a 4-bit operation select signal.

The design can be simulated using **Icarus Verilog, ModelSim, Vivado, or any other Verilog simulator**. The project is suitable for understanding basic digital design, combinational logic, and Verilog HDL programming.

## 🎯 Objectives

* Design an 8-bit ALU using Verilog HDL.
* Perform arithmetic and logical operations.
* Implement the design as combinational logic.
* Create a Verilog testbench for verification.
* Simulate the ALU and observe the output for different operations.

## ⚙️ ALU Operations

| `sel`  | Operation   | Description |
| ------ | ----------- | ----------- |
| `0000` | ADD         | `A + B`     |
| `0001` | SUB         | `A - B`     |
| `0010` | AND         | `A & B`     |
| `0011` | OR          | `A \| B`    |
| `0100` | XOR         | `A ^ B`     |
| `0101` | NOT         | `~A`        |
| `0110` | Shift Left  | `A << 1`    |
| `0111` | Shift Right | `A >> 1`    |
| `1000` | Increment   | `A + 1`     |
| `1001` | Decrement   | `A - 1`     |

For unused operation codes, the output is set to `8'b00000000`.

## 🧩 Inputs and Outputs

### Inputs

* `A` – 8-bit input operand
* `B` – 8-bit input operand
* `sel` – 4-bit operation select

### Output

* `Y` – 8-bit ALU result

## 🛠️ Tools Used

* Verilog HDL
* VS Code
* Icarus Verilog
* GTKWave (optional)
* GitHub

## 📂 Project Files

```text
8-bit-ALU-Verilog/
│
├── README.md
├── alu_8bit.v
├── alu_8bit_tb.v
└── simulation_output.txt
```

## 💻 How to Run in VS Code

### Step 1: Install Icarus Verilog

Install Icarus Verilog and make sure it is added to the system PATH.

### Step 2: Open the project

Open the project folder in VS Code.

### Step 3: Compile the Verilog files

Open the VS Code terminal and run:

```bash
iverilog -o alu_sim alu_8bit.v alu_8bit_tb.v
```

### Step 4: Run the simulation

```bash
vvp alu_sim
```

The testbench displays the input values, selected operation, and ALU result in the terminal.

## 📊 Expected Simulation

For example, if:

```text
A = 25
B = 10
```

The expected results are:

| Operation     | Result |
| ------------- | ------ |
| ADD           | 35     |
| SUB           | 15     |
| AND           | 0      |
| OR            | 27     |
| XOR           | 27     |
| NOT A         | 230    |
| Shift Left A  | 50     |
| Shift Right A | 12     |
| Increment A   | 26     |
| Decrement A   | 24     |

## 🚀 Applications

* Digital calculators
* Microprocessors
* Microcontrollers
* CPU datapaths
* Embedded systems
* Digital logic learning
* Processor design

## 🔮 Future Enhancements

* Add carry and borrow flags.
* Add zero and overflow flags.
* Add status registers.
* Implement the ALU as part of a simple CPU.
* Add waveform generation using GTKWave.

## 👩‍💻 Author

**8-Bit ALU Verilog Project**

Designed using Verilog HDL and simulated using Icarus Verilog.
