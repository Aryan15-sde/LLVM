#!/bin/bash
set -e

echo "=== 1. Building MBAObfuscatorPass ==="
cmake -B build -G Ninja
cmake --build build

echo "=== 2. Emitting LLVM IR from tests/test.c ==="
clang -O0 -Xclang -disable-O0-optnone -S -emit-llvm tests/test.c -o original.ll

echo "=== 3. Running MBAObfuscatorPass & Diffing IR ==="
opt -load-pass-plugin=./build/MBAObfuscatorPass.so -passes=mba-obfuscator -S original.ll -o obf.ll
diff original.ll obf.ll || true

echo "=== 4. Running Obfuscated Binary ==="
clang obf.ll -o obf_bin
./obf_bin
