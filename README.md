<div align="center">

# 📝 8086 Assembly Basic Text Editor
### DOS-Based Console Text Editor & File I/O Utility

[![Architecture](https://img.shields.io/badge/Architecture-x86%20(16--bit%208086)-0052CC?style=for-the-badge)]()
[![Language](https://img.shields.io/badge/Language-Assembly%20(MASM%2FTASM)-8A2BE2?style=for-the-badge)]()
[![Environment](https://img.shields.io/badge/Environment-DOSBox%20%2F%20emu8086-2EA44F?style=for-the-badge)]()

*A lightweight 16-bit x86 Assembly language program that captures real-time keyboard input from the console and writes it directly to a local `.txt` file using MS-DOS `INT 21h` system interrupts.*

</div>

---

## 📖 Overview

**Project 4: Basic Text Editor** demonstrates low-level memory management, character-by-character keyboard buffering, and MS-DOS file handling in **8086 Assembly Language**. Upon execution, the program reads user keystrokes into a 500-byte memory buffer until the `Enter` key (`0Dh`) is pressed, creates a new file (`text.txt`), writes the exact character count to disk, and closes the file handle cleanly.

---

## ✨ Key Features

- **⌨️ Real-Time Character Buffering:** Captures live keyboard input via `INT 21h / AH=01h` and stores characters sequentially in a 500-byte RAM buffer (`buffer db 500 dup('$')`).
- **📏 Dynamic Length Calculation:** Computes the exact byte length of the entered text using pointer arithmetic (`DI - SI`), ensuring no trailing garbage or uninitialized buffer bytes are written to disk.
- **💾 Automated File Creation & Writing:** Uses MS-DOS file system interrupts to create `text.txt`, write the buffered string, and release the file handle.
- **✅ Execution Feedback:** Displays a confirmation prompt (`Text saved successfully!`) and pauses before terminating cleanly back to DOS.

---

## ⚙️ How It Works (Interrupt Breakdown)

The program relies on standard **MS-DOS `INT 21h`** function calls:

| Interrupt / Function | Purpose in Program | Registers Used |
| :--- | :--- | :--- |
| `INT 21h` (`AH = 01h`) | Reads a single character from standard input with echo | `AL` = ASCII character read |
| `CMP AL, 0Dh` | Detects Carriage Return (`Enter` key) to stop input | `AL` = `0Dh` triggers jump to `save_file` |
| `INT 21h` (`AH = 3Ch`) | Creates a new file (`text.txt`) with normal attributes | `CX = 0`, `DX = offset filename`, returns handle in `AX` |
| `INT 21h` (`AH = 40h`) | Writes buffered characters to the opened file handle | `BX` = file handle, `CX` = byte count (`DI`), `DX = offset buffer` |
| `INT 21h` (`AH = 3Eh`) | Closes the file handle and flushes data to disk | `BX` = file handle |
| `INT 21h` (`AH = 09h`) | Prints the `$`-terminated confirmation message | `DX = offset msg` |
| `INT 21h` (`AH = 08h`) | Waits for a final keypress before exiting | Pauses console screen |
| `INT 21h` (`AH = 4Ch`) | Terminates the program and returns control to DOS | Exits cleanly |

---

## 🚀 Getting Started

### Prerequisites
You need an 8086 emulator or assembler environment:
- **[emu8086](https://emu8086-microprocessor-emulator.en.softonic.com/)** *(Recommended for quick execution)*
- **DOSBox** with **MASM** or **TASM**

### Running in emu8086
1. Open **emu8086** and load the `.asm` source file.
2. Click **Emulate** (or press `F5`).
3. Click **Run** in the emulator window.
4. Type your text in the console window and press **`Enter`**.
5. Once `Text saved successfully!` appears, check your emulator's virtual drive directory (typically `C:\emu8086\vdrive\C\`) to view the generated **`text.txt`** file.

### Running in DOSBox (MASM / TASM)
```bash
# Assemble the source file
masm editor.asm;

# Link the object file
link editor.obj;

# Run the executable
editor.exe
