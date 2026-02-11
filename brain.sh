#!/bin/bash

# Interactive Brainfuck Text-to-Code Translator
# Prompts for text input and outputs brainfuck code that would print that text

echo "==================================="
echo "Brainfuck Text-to-Code Translator"
echo "==================================="
echo ""
echo "Enter text to convert to brainfuck:"
read -r input_text

if [ -z "$input_text" ]; then
    echo "No input provided. Exiting."
    exit 1
fi

echo ""
echo "Brainfuck code for '$input_text':"
echo ""

# Convert text to brainfuck
# Strategy: For each character, calculate its ASCII value and generate brainfuck code
echo "$input_text" | python3 -c '
import sys

text = sys.stdin.read().strip()
if not text:
    sys.exit(1)

bf_code = ""
current_value = 0

for char in text:
    target_value = ord(char)
    diff = target_value - current_value
    
    if diff > 0:
        bf_code += "+" * diff
    elif diff < 0:
        bf_code += "-" * abs(diff)
    
    bf_code += "."
    current_value = target_value

print(bf_code)
'

echo ""
echo "==================================="
