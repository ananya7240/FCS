#!/bin/bash
# Practical 1: GCC, time stamping and makefile commands

# --- Check / install GCC ---
gcc --version
# sudo apt update
# sudo apt install build-essential

# --- Compile and run hello program ---
gcc Practical_1.c -o hello
./hello
echo

# --- Four compilation stages ---
gcc -E Practical_1.c -o hello.i      # preprocessing
gcc -S Practical_1.c                 # assembly (Practical_1.s)
gcc -c Practical_1.c                 # object file (Practical_1.o)
gcc Practical_1.o -o hello2          # linking
gcc -Wall Practical_1.c -o hello     # all warnings
ls -l

# --- Time stamping ---
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt    # access time
touch -m -t 202210181920.10 File2.txt    # modify time
stat File2.txt

# --- Makefile ---
cd makefile_lab
make
./test.exe
make            # nothing to do, test.exe is up to date
touch add.c
make            # rebuilds only add.o and relinks
make clean
