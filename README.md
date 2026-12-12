# 🕵️ DeadDrop ASM — Secure Note Management System

A console-based **x86 Assembly (MASM)** application that simulates a password-protected secret vault. Built as a final project for **Computer Organization and Assembly Language (CSP-241)** — Fall 2026 at the Institute of Business Management (IoBM).

The project demonstrates how real-world security concepts — **bitwise XOR encryption, masked input, and raw memory manipulation** — are handled at the CPU and register level, without any high-level language abstractions.

---

## 📌 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [How It Works](#how-it-works)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)
- [How to Build & Run](#how-to-build--run)
- [COAL Concepts Applied](#coal-concepts-applied)
- [Testing](#testing)
- [Limitations & Future Enhancements](#limitations--future-enhancements)
- [Team](#team)
- [Course Info](#course-info)

---

## Overview

**DeadDrop ASM** is a secure, password-protected note vault written entirely in 32-bit x86 Assembly using the **Irvine32** library. It solves the problem of understanding how sensitive data (like passwords) is handled at the hardware level — something modern high-level languages completely hide.

The system:
- Requires a **password to log in** (password is XOR-encrypted in memory).
- Hides typed characters using the **backspace masking trick** (shows `*` instead of the real character).
- Provides a **menu-driven interface** to save and view secret notes.
- **Appends** new notes to the existing buffer safely, without overwriting old ones.

---

## Features

| Feature | Description |
| :--- | :--- |
| 🔐 **Secure Login** | Password is XOR-encrypted at runtime and compared in memory. |
| 🎭 **Masked Input** | Hides typed characters using `*` (backspace trick). |
| 📋 **Menu Navigation** | Text-based menu using `CMP` and `JMP`. |
| 💾 **Pre-loaded Intel** | Memory buffer starts with a secret message. |
| ➕ **Dynamic Appending** | New notes are safely added to the end of the existing buffer. |
| 🛡️ **Buffer Overflow Protection** | Input is capped to prevent memory corruption. |

---

## How It Works

1. **Password Encryption** — The hardcoded plaintext password (`"secret"`) is XOR'd with a key (`0AAh`) at program startup and stored encrypted in memory.
2. **Masked Login** — User types the password; each character is XOR'd with the same key and stored in a user-input buffer. `*` is displayed instead.
3. **Verification** — The encrypted user input is compared byte-by-byte with the encrypted password. Length is also checked.
4. **Vault Access** — On success, the user is shown a menu to **Save Note**, **View Note**, or **Logout**.
5. **Note Appending** — New notes are added after the existing buffer's null terminator, so old data is preserved.

---

## Technologies Used

| Item | Details |
| :--- | :--- |
| **Language** | x86 Assembly (MASM, 32-bit) |
| **Library** | Irvine32 |
| **IDE** | Visual Studio 2022 |
| **Debugging** | Visual Studio Debugger, `DumpRegs` |
| **OS** | Windows 10 / 11 |
| **Assembler** | MASM (ml.exe via VS) |

---

## Project Structure

```
Gym Management System/      ← repo root
├── DeadDrop.asm            ← main source code
├── Final Project Report.pdf ← project report
├── README.md               ← this file
└── .gitignore
```

---

## How to Build & Run

### Prerequisites
- **Visual Studio 2022** (Community edition is fine)
- **Irvine32 library** — [Download here](https://kipirvine.com/asm/gettingStartedVS2022/index.htm) (follow the setup guide)
- MASM assembler (bundled with VS)

### Steps
1. Open Visual Studio → **Create a new project** → **Empty Project (C++)**.
2. Right-click the project → **Add** → **New Item** → **C++ File (.cpp)**. Name it `DeadDrop.asm`.
3. Paste the contents of `DeadDrop.asm` into the file.
4. Right-click the project → **Build Dependencies** → **Build Customizations** → check **masm**.
5. Right-click `DeadDrop.asm` → **Properties** → **Item Type** → **Microsoft Macro Assembler**.
6. Set the project to **x86 (32-bit)** configuration.
7. Press **Ctrl + F5** to build and run.

> ⚠️ Make sure the Irvine32 library is properly configured — otherwise `INCLUDE Irvine32.inc` will fail.

---

## COAL Concepts Applied

| Concept | Where Used | What It Does |
| :--- | :--- | :--- |
| **Registers & Arithmetic (`INC`)** | `input_loop` | Increments `ESI` to point to the next memory address. |
| **Boolean & Comparison (`XOR`, `CMP`, `TEST`)** | `encrypt_loop`, `input_loop` | XOR encrypts password. `CMP` verifies length/characters. `TEST` checks for empty inputs. |
| **Jumps & Loops (`JMP`, `JE`, `JNE`, `JL`, `JG`, `LOOP`)** | Throughout | Controls program flow (menu → note, login → fail). |
| **Arrays & Pointers (`OFFSET`, `[ESI]`)** | `encrypt_loop`, `save_note` | Manipulates strings character-by-character in memory. |
| **Irvine32 Library** | `main` | `WriteString`, `ReadChar`, `WriteChar`, `Crlf` for UI. |
| **Stack (`PUSH`, `POP`)** | `input_loop` | Saves the original character while the backspace trick clears the screen. |

---

## Testing

The program was tested with multiple scenarios:

| Test Case | Expected Result | Status |
| :--- | :--- | :--- |
| Correct password (`secret`) | Access Granted → Menu shown | ✅ Pass |
| Incorrect password | Access Denied → Program exits | ✅ Pass |
| Empty input | Treated as wrong password | ✅ Pass |
| Buffer overflow attempt (>19 chars) | Extra characters ignored | ✅ Pass |
| Save multiple notes | New notes appended without overwriting | ✅ Pass |
| View notes after logout/login | Notes persist in RAM | ✅ Pass |

---

## Limitations & Future Enhancements

### Limitations
- Data is stored in **RAM only** — not saved to disk (no File I/O implemented).
- Password is **hardcoded** and cannot be changed by the user at runtime.
- **Console-based interface** only.

### Future Enhancements
- Add **File I/O** (save/load notes from disk).
- Allow **multiple user accounts** with changeable passwords.
- Implement **stronger encryption** (e.g., AES-like algorithm).
- Add **account lockout** after multiple failed attempts.
- Improve **masked input** to support backspace editing.

---
## 💻 Program Interface (Console Output)

Here is how the application looks and behaves when running in the console:

### 1. Secure Login Screen
The password is masked using asterisks `*` to prevent shoulder surfing. The input is XOR-encrypted in the background.
```text
--- SECRET AGENT LOGIN ---
Enter Password: ******

ACCESS GRANTED! Welcome Agent.

--- SECRET VAULT MENU ---
1. Save Note
2. View Note
3. Logout
Enter Choice:

Your Secret Note: 
TOP SECRET: Sir Shabeeb Will Award Us Full Marks
Assumption: Inshallah
[New Note typed by user]


```

### Yeh kaise kaam karega?
Jab tum yeh code GitHub par paste karoge, toh GitHub is ` ```text ` wale block ko ek **mini-terminal** ki tarah dikhayega. Teacher ko bilkul clear nazar aayega ke program chalne ke baad screen kaisi dikhti hai, aur tumhe screenshots upload karne ki tension bhi nahi rahegi.

Isko README mein add kar ke commit kar do. Agar koi aur cheez missing ho toh batao!
---
## Team

| Name | Student ID | Contribution |
| :--- | :--- | :--- |
| **Haseeb Ahmed** | 20251-39916 | Program design & full code implementation |
| **Amaanullah Memon** | 20251-39357 | Report writing & testing |
| **Angal Magsi** | 20251-39359 | Research & documentation |

---

## Course Info

| Field | Details |
| :--- | :--- |
| **Course** | Computer Organization and Assembly Language (CSP-241) |
| **Semester** | 3rd Semester, Fall 2026 |
| **Instructor** | Syed Shabeeb Raza |
| **Institution** | Institute of Business Management (IoBM), College of Computer Science & Information Systems |
| **Submission Date** | 17th December, 2026 |

---

## License

This project is open-source and available under the **MIT License**.

---

> _"Sir Shabeeb Will Award Us Full Marks — Assumption: Inshallah"_
> — Pre-loaded in the DeadDrop vault 🕶️
