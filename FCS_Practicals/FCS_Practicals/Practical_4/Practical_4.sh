#!/bin/bash
# Practical 4: Basic and user status commands

whoami
id
id -un
id -u
who -H
tty
hostname
uname -a
uname -r
uname -m
uptime
uptime -p
free -h
date
date +"%Y-%m-%d %H:%M:%S"
cal
cal -3
history | tail -n 5
help pwd | head -n 4
man -f ls
# Studied (not run in script): su - <user>, sudo -l, clear, reboot
