\# Verilog Digital Design Projects



\*\*Author:\*\* DARSHHAN S S  

\*\*Tools:\*\* Icarus Verilog 12.0, GTKWave 3.3  

\*\*Course:\*\* Electronics \& Communication Engineering, PES University (2026)



\## 📁 Projects



| # | Project | Description | Key Concepts |

|---|---------|-------------|---------------|

| 1 | \*\*4-Bit Counter\*\* | Synchronous up-counter with async reset | Sequential logic, clock dividers |

| 2 | \*\*Shift Register (SIPO)\*\* | Serial-In Parallel-Out 4-bit shift register | Serial-parallel conversion, flip-flops |

| 3 | \*\*4-Bit ALU\*\* | Arithmetic Logic Unit (8 operations) | Combinational logic, case statements |

| 4 | \*\*Sequence Detector (101)\*\* | Mealy FSM detecting "101" pattern | FSM, state encoding, overlapping detection |



\## 🚀 How to Simulate



```bash

\# Compile

iverilog -o sim/design.vvp rtl/design.v tb/design\_tb.v



\# Simulate

vvp sim/design.vvp



\# View waveforms

gtkwave sim/design.vcd

