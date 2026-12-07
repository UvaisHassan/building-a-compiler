
#!/bin/bash
set -e

# Clean previous build
rm -rf out

# Compile AST generator
javac -d out com/craftinginterpreters/tool/GenerateAst.java

# Generate AST classes
java -cp out com.craftinginterpreters.tool.GenerateAst ./com/craftinginterpreters/lox/

echo "AST generation complete."
