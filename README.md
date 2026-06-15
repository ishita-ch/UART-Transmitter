# UART Transmitter using Verilog HDL

## Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) using Verilog HDL. The transmitter converts 8-bit parallel data into serial data using a Finite State Machine (FSM).

---

## Features

- FSM based UART Transmitter
- 8-bit Serial Data Transmission
- Start Bit and Stop Bit Generation
- Shift Register based Data Transfer
- Bit Counter
- Verilog Testbench
- Functional Verification

---

## FSM States

IDLE → START → DATA → STOP → IDLE

| State | Function |
|--------|----------|
| IDLE | Wait for transmission |
| START | Send start bit (0) |
| DATA | Send 8 data bits |
| STOP | Send stop bit (1) |

---

## Project Structure

```text
UART-Transmitter/
│
├── src/
├── tb/
├── waveform/
├── block_diagram/
├── state_diagram/
└── README.md
```

---

## Block Diagram

![Block Diagram](block_diagram/uart_block_diagram.png)

---

## FSM State Diagram

![FSM State Diagram](state_diagram/uart_state_diagram.png)

---

## Simulation Waveform

![Waveform](waveform/uart_waveform.png)

---

## Tools Used

- Verilog HDL
- VS Code
- Icarus Verilog
- EDA Playground / EPWave
- Git
- GitHub

---

## Simulation Commands

Compile

```bash
iverilog -o uart src/uart_tx.v tb/uart_tx_tb.v
```

Run

```bash
vvp uart
```

---

## Author

Developed as a VLSI RTL Design Project.