# Verilog Fundamentals

Learning Verilog step by step - RTL design, testbenches and waveforms.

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
