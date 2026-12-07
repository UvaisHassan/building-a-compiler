
#!/bin/bash
set -e

# Clean previous build
rm -rf out

# Compile Lox interpreter and dependencies
javac -d out com/craftinginterpreters/lox/Lox.java

# Execute Lox
java -cp out com.craftinginterpreters.lox.Lox ./input_examples/input.txt
