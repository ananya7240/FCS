#!/bin/bash
# Practical 11: Cloud based VM and basic Linux operations
# Run on the Google Compute Engine VM (cloud-lab-vm).

pwd
ls
mkdir cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h /
uname -a
