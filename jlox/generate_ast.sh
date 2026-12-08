
#!/bin/bash
set -e

# Clean previous build
rm -rf jlox/out

# Compile AST generator
javac -sourcepath jlox/src -d jlox/out jlox/src/com/craftinginterpreters/tool/GenerateAst.java

# Generate AST classes
java -cp jlox/out com.craftinginterpreters.tool.GenerateAst jlox/src/com/craftinginterpreters/lox/

echo "AST generation complete."
