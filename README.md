# Dr. Quine

Dr. Quine is a programming project focused on **quines**—programs that reproduce their own source code without reading their source file from disk. Beyond basic self-replication, the project explores macro/procedure constraints, file generation, and bounded recursion across C and x86-64 NASM assembly.

## Project Overview

A quine challenges you to separate **code** from **data** while keeping them mutually consistent. In practice, that usually means using format strings, escape sequences, and careful argument ordering so that printing or writing the template reproduces every byte of the original file—including comments, indentation, and trailing newlines.

## Programs

### 1. Colleen
* **Goal:** Print its own source code to standard output.
* **Key ideas:** Uses a helper routine/procedure, comments (including one inside `main`), and format-string self-referencing without opening the source file.

### 2. Grace
* **Goal:** Write an exact copy of itself to `Grace_kid.s` upon execution.
* **Key ideas:** Relies on file I/O (`fopen`, `fprintf`, `fclose`) and macro-driven structure rather than extra functions, ensuring `diff` between the source and generated file is empty.

### 3. Sully
* **Goal:** Recursively generate, compile, and execute numbered copies (`Sully_X`) starting from an initial counter (`5`), decrementing down to `0`.
* **Key ideas:** Combines file generation, build/execution commands, stop conditions (`i < 0`), and artifact cleanup so the directory stays within expected file-count limits.

## Repository Layout

```text
.
├── Makefile
├── Colleen.*     # Self-printing quine
├── Grace.*       # File-copying quine
└── Sully.*       # Recursive quine
```

## Building & Testing (General Workflow)

1. **Build** the binaries using `Makefile` (typically supporting `all`, `clean`, `fclean`, and `re`).
2. **Run Colleen** and pipe its output to a file, then compare against `Colleen`'s source.
3. **Run Grace** and verify that the generated `Grace_kid.*` matches `Grace`'s source.
4. **Run Sully** in a clean working directory and verify the recursion stops at `0`, diffs show only the decremented counter, and leftover build artifacts match expectations.

## Common Pitfalls

* **Format-string mismatches:** Every placeholder (`%s`, `%c`, `%d`, or positional equivalents) must match the exact argument types and order passed to `fprintf`/`printf`.
* **Editor formatting:** Auto-wrapping long format lines or stripping trailing newlines will break byte-for-byte quine checks.
* **Calling conventions & alignment (Assembly):** Keep stack alignment intact before calling C library functions, and avoid unescaped `%` characters in templates.
* **Recursion & cleanup:** Make sure the stop condition terminates cleanly and verify whether object files (`.o`) are kept or removed before counting files.

## Use of AI

AI tools were used during development to assist with debugging, understanding x86-64 NASM assembly conventions, and drafting documentation.
