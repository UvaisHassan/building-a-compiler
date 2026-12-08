
#!/bin/bash
set -e

# Clean previous build
rm -rf jlox/out

# Compile Lox interpreter and dependencies
javac -sourcepath jlox/src -d jlox/out jlox/src/com/craftinginterpreters/lox/Lox.java

# Execute Lox
java -cp jlox/out com.craftinginterpreters.lox.Lox jlox/examples/input.txt
