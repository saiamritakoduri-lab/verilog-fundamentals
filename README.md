# Verilog Fundamentals

Learning Verilog step by step - RTL design, testbenches and waveforms.
## Progress

- [x] 01. Multiplexer
- [x] 02. ALU 4-bit
- [x] 03. Counter
- [X] 04. Universal Shift Register
- [X] 05. FSM 1011 Detector
- [X] 06. Traffic Light Controller
- [X] 07. Synchronous FIFO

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
![Waveform](counter_waveform.png)

### RTL Diagram
![RTL Diagram](counter_rtl.png)
## 04 - Universal Shift Register

A 4-bit universal shift register that can hold, shift right, shift left and parallel load based on the mode select lines.

| Mode | Operation |
| --- | --- |
| 00 | Hold |
| 01 | Shift Right |
| 10 | Shift Left |
| 11 | Parallel Load |

### Files
- `universalshiftregister.v` - RTL design
- `universalshiftregister_tb.v` - Testbench

### Waveform
![Waveform](usr_waveform.png)

### RTL Diagram
![RTL Diagram](usr_rtl.png)

## 05 - FSM 1011 Sequence Detector

A Moore FSM that detects the sequence 1011 in a serial input stream. Overlapping sequences are also detected.

| State | Meaning |
| --- | --- |
| S0 | Nothing detected |
| S1 | Got 1 |
| S2 | Got 10 |
| S3 | Got 101 |
| S4 | Got 1011, output = 1 |

### Files
- `sequence_detector_1011.v` - RTL design
- `sequence_detector_1011_tb.v` - Testbench

### Waveform
![Waveform](fsm_1011_waveform.png)

### RTL Diagram
![RTL Diagram](fsm_1011_rtl.png)
## 06 - Traffic Light Controller (TLC)

A 4-state FSM based traffic light controller for a highway and a side road. Green stays for 10 clock cycles and yellow for 3 clock cycles.

| State | Highway | Side Road |
| --- | --- | --- |
| S0 | Green | Red |
| S1 | Yellow | Red |
| S2 | Red | Green |
| S3 | Red | Yellow |

### Files
- `TLC.v` - RTL design
- `TLC_tb.v` - Testbench

### Waveform
![Waveform](TLC_waveform.png)

### RTL Diagram
![RTL Diagram](TLC_rtl.png)

## 07 - Synchronous FIFO

An 8x8 synchronous FIFO (8 locations, 8-bit data) using read and write pointers with a counter to generate full and empty flags. Data written first is read out first.

| Signal | Description |
| --- | --- |
| wr_en | Write enable |
| rd_en | Read enable |
| din | Data input |
| dout | Data output |
| full | High when FIFO has 8 entries |
| empty | High when FIFO has 0 entries |

### Files
- `FIFO.v` - RTL design
- `FIFO_tb.v` - Testbench

### Waveform
![Waveform](fifo_waveform.png)

### RTL Diagram
![RTL Diagram](fifo_rtl.png)


