# Verilog Fundamentals

Learning Verilog step by step - RTL design, testbenches and waveforms.
## Progress

- [x] 01. Multiplexer
- [x] 02. ALU 4-bit
- [x] 03. Counter
- [ ] 04. Universal Shift Register
- [ ] 05. FSM 1011 Detector
- [ ] 06. Traffic Light Controller
- [ ] 07. Synchronous FIFO

## 01 - 4x1 Multiplexer

A 4x1 multiplexer selects one of the four inputs based on the select lines.

| Sel | Output |
| --- | --- |
| 00 | I0 |
| 01 | I1 |
| 10 | I2 |
| 11 | I3 |

### Files
- `mux4x1.v` - RTL design
- `mux4x1_tb.v` - Testbench

### Waveform
![Waveform](mux_waveform.png)

### RTL Diagram
![RTL Diagram](mux_rtl.png)

## 02 - ALU

A 4-bit ALU that performs arithmetic and logic operations based on the select lines.

| Sel | Operation |
| --- | --- |
| 000 | Add |
| 001 | Subtract |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT |
| 110 | Greater than |
| 111 | Equal to |

### Files
- `alu.v` - RTL design
- `alu_tb.v` - Testbench

### Waveform
![Waveform](alu_waveform.png)

### RTL Diagram
![RTL Diagram](alu_rtl.png)

## 03 - Counter

A 4-bit synchronous up counter with reset and enable. It counts from 0 to 15 and wraps back to 0.

| Rst | En | Count |
| --- | --- | --- |
| 1 | X | 0 |
| 0 | 0 | Hold |
| 0 | 1 | Count + 1 |

### Files
- `counter.v` - RTL design
- `counter_tb.v` - Testbench

### Waveform
![Waveform](03_Counter/counter_waveform.png)

### RTL Diagram
![RTL Diagram](03_Counter/counter_rtl.png)
