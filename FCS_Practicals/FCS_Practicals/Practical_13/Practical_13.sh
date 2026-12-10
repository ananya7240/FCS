#!/bin/bash
# Practical 13: System performance monitoring in Linux

# sudo apt update
# sudo apt install htop sysstat

top -b -n 1 | head -n 7      # interactive: run 'top', press q to quit
# htop                       # interactive: F10 to exit
vmstat
vmstat 2 3
iostat
iostat 2 3
free -h
