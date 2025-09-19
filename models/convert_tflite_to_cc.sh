#!/bin/bash
# File: convert_tflite_to_cc.sh

# Check if the input file is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <tflite_file>"
    exit 1
fi

TFLITE_FILE="$1"
OUTPUT_FILE="${TFLITE_FILE%.tflite}.cc"

# Check if the input file exists
if [ ! -f "$TFLITE_FILE" ]; then
    echo "Error: File '$TFLITE_FILE' not found."
    exit 2
fi

# Convert the .tflite file to a C source file
xxd -i "$TFLITE_FILE" > "$OUTPUT_FILE"
echo "Created C source file: $OUTPUT_FILE"

# Optionally print the file to the terminal
echo "Contents of $OUTPUT_FILE:"
cat "$OUTPUT_FILE"
