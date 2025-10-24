#!/bin/bash

# Setup incron
incrontab /incrontab
incrontab --list

# Run incrond in foreground
/usr/sbin/incrond -n