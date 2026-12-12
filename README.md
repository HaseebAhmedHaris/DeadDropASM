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
- [Program Interface (Console Output)](#program-interface-console-output)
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

```text
DeadDrop-ASM/               ← repo root
├── DeadDrop.asm            ← main source code
├── Final Project Report.pdf ← project report
├── README.md               ← this file
└── .gitignore
