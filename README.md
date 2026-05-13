# File Change Watcher (C++)

## Objective
Tracking asset changes is critical in VFX pipelines to prevent rendering an outdated model. Build a C++ CLI tool that monitors a directory (e.g., `assets/`) and logs any file changes (add, edit, delete) to a `changes.txt` file.

## Task
1. Write a C++ program that accepts a directory path as an argument.
2. It must monitor that directory continuously.
3. When a file is created, modified, or deleted, it must append a log entry to `changes.txt` in the current working directory.
4. The log entry format is up to you, but it must contain the filename.

## Instructions
1. Implement your code in `main.cpp`.
2. A `Makefile` is provided. Running `make` should build an executable named `watcher`.
3. The autograder will build your code, run it in the background, make file modifications in a test directory, and then parse your `changes.txt` to verify you caught them all!
