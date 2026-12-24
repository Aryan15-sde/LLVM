# MBAObfuscatorPass

**Compiler-Level Anti-Hacking Using LLVM 21 Passes**

An out-of-tree **LLVM 21 New Pass Manager** plugin that applies two-round **Mixed Boolean-Arithmetic (MBA)** obfuscation to LLVM Intermediate Representation (IR), rewriting `add` and `sub` into equivalent bitwise chains while preserving exact runtime output.

- **Institution:** JSS Academy of Technical Education, Bengaluru *(Affiliated to VTU, Belagavi)*
- **Department:** Computer Science and Engineering
- **Subject:** OOPS IN JAVA (2026–27)
- **Guide:** Dr. Pradeep H K

## Team Members

| Sr. No. | Name | USN |
| :---: | :--- | :---: |
| 1 | Aryan V | `1JS25CS027` |
| 2 | Bharath Kumar | `1JS25CS030` |
| 3 | Dharmaraju N R | `1JS25CS045` |

## Implemented MBA Identities

| Operation | Original IR | Obfuscated Equivalent (2 Rounds) |
| :--- | :---: | :--- |
| Addition (`a + b`) | `add` | `(a ^ b) + ((a & b) << 1)` |
| Subtraction (`a - b`) | `sub` | `(a ^ ~b) + ((a & ~b) << 1) + 1` |

## Project Structure

| File / Folder | Purpose |
| :--- | :--- |
| `src/MBAObfuscatorPass.cpp` | LLVM 21 pass plugin source |
| `tests/test.c` | Sample C test program |
| `docs/MBAObfuscatorPass_Lab_Report.pdf` | Team lab report |
| `docs/presentation.pptx` | Presentation slides |
| `docs/*.png` | Diagrams and output screenshots |
| `CMakeLists.txt` | Build configuration |
| `run.sh` | Build and demo script |
| `.gitignore` | Ignored build files |
| `LICENSE` | MIT License |
| `README.md` | Project overview |

## Quick Start (Ubuntu 24.04 / WSL 2)

```bash
sudo apt update
sudo apt install -y clang llvm llvm-dev cmake ninja-build

chmod +x run.sh
./run.sh
```

## Sample Output

```text
Enter two numbers: 6 7
Add: 13 | Sub: -1 | Xor: 1 | And: 6 | Or: 7
```

![Terminal Output](docs/terminal_output.png)

## Documentation

| File | Description |
| :--- | :--- |
| [MBAObfuscatorPass_Lab_Report.pdf](docs/MBAObfuscatorPass_Lab_Report.pdf) | Complete team laboratory report |
| [presentation.pptx](docs/presentation.pptx) | Project presentation slides |

## License

Released under the [MIT License](LICENSE).
