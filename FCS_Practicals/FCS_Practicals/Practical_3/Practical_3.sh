#!/bin/bash
# Practical 3: pwd, cd, mkdir, rmdir

pwd
mkdir ~/dir_lab
cd ~/dir_lab
mkdir -pvm 755 app/build/logs/2026
ls -R app
ls -ld app app/build/logs/2026

# pwd -L vs pwd -P
ln -s /usr/share/doc link_dir
cd link_dir
pwd -L
pwd -P
cd ~
pwd
cd /
pwd

# rmdir
cd ~/dir_lab
rmdir app            # fails: directory not empty
rmdir -pv app/build/logs/2026
ls
