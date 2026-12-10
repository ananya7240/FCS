#!/bin/bash
# Practical 6: free and vmstat, then monitor mem demo

free -h
vmstat 1 3

gcc -Wall Practical_6_sbrk.c   -o sbrk_demo   && ./sbrk_demo
gcc -Wall Practical_6_malloc.c -o malloc_demo && ./malloc_demo
gcc -Wall Practical_6_mem.c    -o mem_demo

# Run mem_demo in background and watch VmSize / VmRSS
# (it waits on ENTER, so feed it delayed input)
( sleep 2; echo; sleep 2; echo; sleep 2; echo ) | ./mem_demo &
PID=$!
sleep 1; grep -E "VmSize|VmRSS" /proc/$PID/status    # before malloc
sleep 2; grep -E "VmSize|VmRSS" /proc/$PID/status    # after malloc(100MB)
sleep 2; grep -E "VmSize|VmRSS" /proc/$PID/status    # after memset()
wait
