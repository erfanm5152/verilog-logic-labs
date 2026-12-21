# Verilog Logic Labs

This release revisits three digital logic topics from coursework at Amirkabir University of Technology. It includes independent SystemVerilog examples for parity, encoding and multiplexing, and unsigned comparison. The two handwritten diagrams are from the student's coursework. The RTL examples and self-checking testbench were written for this release.

| Topic | Design and notes |
| --- | --- |
| Parity | A reduction XOR and sum-of-products expression compute the same even-parity bit. [Student parity and Karnaugh-map sketch](lab-04-parity/design-notes.png) |
| Encoding and selection | Parameterized one-hot decoders, a four-input encoder with an explicit valid output, and a multiplexer. [Student gate-level multiplexer sketch](lab-05-encoding/design-notes.png) |
| Comparison | A parameterized comparator exposes separate less-than, equal and greater-than signals. The bench checks widths of three and eight bits. |

## Simulate

Install Icarus Verilog and run **./simulate.ps1** in PowerShell. The script compiles the self-checking SystemVerilog bench and generates build files under **build/**. The checks cover all parity inputs, all decoder indices and multiplexer patterns, and every pair of 8-bit comparator operands.
