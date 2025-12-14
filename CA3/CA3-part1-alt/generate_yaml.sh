#!/bin/bash
# Make the script executable: chmod +x generate_yaml.sh

# Get absolute path of current folder
ABS_PATH="$(pwd)"

# Generate linuxVM.yaml from template
sed "s|\${ABS_PATH}|$ABS_PATH|g" linuxVM.template.yaml > linuxVM.yaml

echo "linuxVM.yaml generated successfully with absolute paths."
