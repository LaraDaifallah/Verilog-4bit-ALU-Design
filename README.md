<div align="center">

# 🧮 4-bit ALU in Verilog
### ➕ Add. ➖ Subtract. 🔀 OR. 🔗 AND. Built from single gates up.

![Verilog](https://img.shields.io/badge/Verilog-HDL-8e44ad?style=for-the-badge)
![Quartus](https://img.shields.io/badge/Intel_Quartus-II_9.0-0071C5?style=for-the-badge&logo=intel&logoColor=white)
![Icarus Verilog](https://img.shields.io/badge/tested_with-Icarus_Verilog-34495e?style=for-the-badge)

![Width](https://img.shields.io/badge/datapath-4--bit-3498db?style=flat-square)
![Ops](https://img.shields.io/badge/operations-4-e67e22?style=flat-square)
![Styles](https://img.shields.io/badge/styles-behavioral_%2B_dataflow-9b59b6?style=flat-square)
![Tests](https://img.shields.io/badge/testbench-1024%2F1024_✓-27ae60?style=flat-square)

**A modular arithmetic logic unit that grows from one full adder into a complete ALU, written twice (behavioral and dataflow) and checked against every possible input.**

📄 [Project Report](docs/project-report.pdf) · 🧩 [Verilog Sources](rtl/) · 🧪 [Testbench](tb/alu_tb.v) · 🖼️ [Quartus Schematics](quartus/)

</div>

---

## 🎛️ What it does

Give it two 4-bit numbers `a` and `b`, pick an operation with the 3-bit `op`, and it gives you the result.

| `op` | Operation | Result |
| :---: | --- | --- |
| `000` | ➖ Subtraction | `a - b` |
| `001` | ➕ Addition | `a + b` |
| `010` | 🔀 Bitwise OR | `a \| b` |
| `011` | 🔗 Bitwise AND | `a & b` |
| `100`–`111` | 💤 Unassigned | `4'bzzzz` (high impedance) |

Arithmetic results keep the low four bits. `cout_add` and `cout_sub` expose the arithmetic carry outputs independently of the selected operation. For unsigned subtraction, `cout_sub = 1` means no borrow.

---

## 🧱 How it's built, from the bottom up

```mermaid
flowchart BT
    G["⚡ XOR · AND · OR gates"] --> FA["🔧 full_adder"]
    FA --> ADD["➕ addition_code<br/>4 full adders, ripple carry"]
    FA --> SUB["➖ subtraction_code<br/>a + ~b + 1"]
    G --> LOG["🔀 bitwise_or · 🔗 bitwise_and"]
    ADD --> ALU["🧮 alu_behavioral / alu_dataflow"]
    SUB --> ALU
    LOG --> ALU
```

- 🔧 **Full adder:** XOR, AND, and OR gates implement a one-bit adder.
- ➕ **Addition:** four full adders form a ripple-carry adder, with carry-in tied to zero in the ALU.
- ➖ **Subtraction:** computes `a + ~b + 1` using the same full-adder structure.
- 🔀 **Logic operations:** per-bit AND and OR gates.

### ✌️ Two ALU styles, same behavior

| | 🧠 Behavioral (`alu_behavioral.v`) | 🌊 Dataflow (`alu_dataflow.v`) |
| --- | --- | --- |
| **Selection** | `always @(*)` block with a `case` statement | continuous conditional assignment (`? :`) |
| **Result port** | `Cout` | `result` |

---

## 🧪 Verified

The testbench in [`tb/alu_tb.v`](tb/alu_tb.v) runs **both** ALUs through every combination of `a`, `b` and the four opcodes (16 × 16 × 4 = **1024 cases**) and compares them with the expected answer. It also checks that unused opcodes give high impedance.

```bash
iverilog -g2012 -o alu_tb.vvp tb/alu_tb.v rtl/*.v
vvp alu_tb.vvp
```

```
PASS: all 1024 cases match for both alus
```

Every submodule instance has a name (for example `bitwise_and u_and (...)`), so the design builds in standard simulators, not only in Quartus.

---

## 📁 Repository guide

| Path | What's inside |
| --- | --- |
| 🧩 `rtl/alu_behavioral.v`, `rtl/alu_dataflow.v` | The two ALU implementations |
| ➕ `rtl/full_adder.v`, `rtl/addition_code.v`, `rtl/subtraction_code.v` | Arithmetic modules |
| 🔀 `rtl/bitwise_and.v`, `rtl/bitwise_or.v` | Logic modules |
| 🧪 `tb/alu_tb.v` | Exhaustive testbench |
| 🖼️ `quartus/*.bdf`, `quartus/*.bsf` | Quartus block diagrams and symbol |
| 📐 `quartus/*.qpf` | Original Quartus project metadata |
| 📈 `waveforms/*.vwf` | Saved Quartus waveforms for each module and both ALUs |
| 📄 [`docs/project-report.pdf`](docs/project-report.pdf) | Original coursework report |

---

## 🛠️ Opening it in Quartus

The project metadata identifies **Quartus II 9.0** and revision `prjjj`. The original archive does **not** include the matching `.qsf` settings file, so the `.qpf` alone is not a complete build configuration.

1. 📂 Create a Quartus project in a working copy of this repository.
2. ➕ Add the seven `.v` files from `rtl/` (and the `.bdf` files from `quartus/` if you want the schematics).
3. 🎯 Choose `alu_behavioral` or `alu_dataflow` as the top-level entity and pick a target device.
4. ▶️ Run analysis and compilation, then open a matching `.vwf` file from `waveforms/` in a compatible Quartus waveform/simulation tool. Regenerate node assignments if the new project needs it.

The `.bdf` files can also be opened on their own to see the original schematic implementation. Simulation workflows vary between Quartus versions.

---

<div align="center">

**👩‍💻 Author:** Lara Daifallah · Birzeit University

⭐ *Small ALU, big ideas. Leave a star if it helped!*

</div>
