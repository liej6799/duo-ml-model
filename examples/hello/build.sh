#!/bin/bash

# Build script for helloworld example

# Set toolchain prefix for Duo
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
REPO_DIR=$(cd "${SCRIPT_DIR}/../.." && pwd)
export TOOLCHAIN_PREFIX=${REPO_DIR}/toolchain/riscv64-linux-musl-x86_64/bin/riscv64-unknown-linux-musl-

# Set compiler flags
export CFLAGS="-Os -g"

# Set linker flags
export LDFLAGS="-static"

# Change to script directory to run make
cd ${SCRIPT_DIR}

# Run make
make clean
make

if [ $? -eq 0 ]; then
    echo "Build successful!"
    echo "Binary: ./helloworld"
else
    echo "Build failed!"
    exit 1
fi
