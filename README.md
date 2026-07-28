# Digital VLSI Design Portfolio

**Author:** Darshan | **University:** PES University, ECE 2026  
**Tools:** Icarus Verilog 12.0, GTKWave 3.3, Git, GitHub

---

## 📁 Projects

### 1. 4-Bit Synchronous Counter
- Async reset, posedge-triggered up-counter (0-15)
- **Advanced self-checking testbench: 30/30 tests PASSED**
- Tests: reset, full range, wrap-around, mid-count reset, rapid reset, LSB toggle

### 2. SIPO Shift Register
- 4-bit Serial-In Parallel-Out shift register
- Verified 4-cycle fill and bit-by-bit shifting

### 3. 4-Bit ALU (Arithmetic Logic Unit)
- 8 operations: ADD, SUB, AND, OR, XOR, NOT, SHIFT LEFT, SHIFT RIGHT
- Combinational design with full opcode coverage

### 4. FSM Sequence Detector ("101")
- Mealy machine, 4 states, overlapping detection
- Verified with input stream, detects at multiple positions

---

## 🛠️ Tools & Skills Demonstrated

| Skill | Tool/Method |
|-------|-------------|
| RTL Design | Verilog HDL |
| Simulation | Icarus Verilog 12.0 |
| Waveform Analysis | GTKWave 3.3 |
| Self-Checking Testbenches | Verilog tasks, automated PASS/FAIL |
| Version Control | Git, GitHub |
| Documentation | Markdown, waveform screenshots |

---

## 🚀 How to Simulate

```bash
# Compile
iverilog -o sim/design.vvp rtl/design.v tb/design_tb.v

# Simulate
vvp sim/design.vvp

# View Waveforms
gtkwave sim/design.vcd

##📂 Project Structure

###verilog-digital-design/
├── README.md
├── .gitignore
├── 01_counter/
│   ├── rtl/counter.v
│   ├── tb/counter_tb.v
│   ├── tb/counter_tb_advanced.v    ← Advanced self-checking
│   ├── sim/
│   └── waves/
├── 02_shift_register/
├── 03_alu/
└── 04_sequence_detector/