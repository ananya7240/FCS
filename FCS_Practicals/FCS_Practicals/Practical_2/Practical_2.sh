#!/bin/bash
# Practical 2: Navigation, file manipulation and viewing

pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
ls -l

cat -n primary.txt
head -n 3 /etc/passwd
whereis ls
whatis ls
ls -lah ~/linux_lab/docs

cd ~
rm -rv ~/linux_lab
ls
