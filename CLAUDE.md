# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository is for developing machine learning applications for the Milk-V Duo series of single-board computers. The target hardware is the Milk-V Duo with CV1000B/CV1800B chip (RISC-V architecture).

The project is currently in early stages with minimal ML-specific content. The `examples/hello/` directory demonstrates the basic build and deployment workflow.

## Build Environment

### Toolchain Setup

This project includes its own RISC-V cross-compilation toolchain in `toolchain/`:

- **Toolchain**: `riscv64-unknown-linux-musl-gcc` (included in repo)
- **Architecture**: rv64imafdcv0p7xthead
- **ABI**: lp64d
- **CPU**: c906fdv

The build scripts automatically reference the toolchain at `toolchain/riscv64-linux-musl-x86_64/`. No external dependencies or PATH configuration required.

### Building Examples

Each example has its own build script that sets required environment variables:

```bash
cd examples/[example-name]
./build.sh
```

Or manually with Make:

```bash
export TOOLCHAIN_PREFIX=riscv64-unknown-linux-musl-
export CFLAGS="-Os -g"
export LDFLAGS="-static"
make
```

All builds use static linking for easier deployment to the target device.

### Deployment

The default device configuration:
- **IP**: 192.168.42.1
- **User**: root
- **Password**: milkv

Use the provided scripts:

```bash
# Deploy binary to device
./deploy.sh

# Run binary on device (via SSH)
./run.sh
```

The deploy script copies the binary to `/root/` on the device. The run script executes it remotely and displays output.

## Project Structure

- `toolchain/` - RISC-V cross-compilation toolchain (self-contained)
- `examples/` - Example applications demonstrating build and deployment
  - Each example contains:
    - Source code (`*.c`)
    - `Makefile` - Build configuration
    - `build.sh` - Build script with toolchain setup
    - `deploy.sh` - Deployment script for SCP transfer
    - `run.sh` - Remote execution script

## Architecture Notes

The Milk-V Duo platform has specific constraints:

1. **Static Linking Required**: Use `-static` in LDFLAGS to ensure binaries run on the minimal device OS
2. **Optimization**: Use `-Os` for size optimization, critical for constrained flash/storage
3. **Cross-compilation**: All builds must be done on a host system, not on the device itself
4. **RISC-V Architecture**: The primary target is RISC-V64; ARM64 toolchains may be needed for newer Duo256M/DuoS variants

## Related Repositories

For hardware abstraction, peripheral drivers, and system libraries, refer to the `duo-examples` repository. This ML-focused repository is now self-contained with its own toolchain.
