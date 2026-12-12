# Nearest-Centroid Classification on ARM Cortex-M3

This project assigns eight 2D points to the nearer of two fixed centroids, the assignment step of k-means. It pairs a C reference with a bare-metal Thumb assembly routine for ARM Cortex-M3. Both compare squared Euclidean distances on coordinates scaled by ten, so the classification uses integer arithmetic and skips square roots.

- [`main.c`](main.c) prepares the sample coordinates and prints the C reference’s per-point labels and both implementations’ majority class.
- [`classification.s`](classification.s) receives the array pointers in `R0` and `R1`, advances through each coordinate pair with post-indexed loads, and returns the majority class in `R0`. It preserves `R4–R11` across the call.

Equal distances assign a point to class 1. Equal class counts return class 0.

## Sample result

The C reference assigned five points to class 1 and three to class 0. Both implementations returned class 1. A native run of the C reference and a local interpreter running Thumb instructions decoded from the assembled object agreed on four cases, including both tie rules. The interpreter also verified that the routine restored `R4–R11` and the stack pointer.

## Assemble and inspect

With Clang and LLVM installed, assemble and disassemble the routine without board-specific files.

```sh
build_dir=$(mktemp -d)
clang --target=arm-none-eabi -mcpu=cortex-m3 -mthumb -c classification.s -o "$build_dir/classification.o"
llvm-objdump -d "$build_dir/classification.o"
```

On macOS, use `xcrun llvm-objdump` if `llvm-objdump` is outside your `PATH`. Building and running the full firmware demo requires the original LPC17 startup code, linker configuration, and a runtime that routes `printf` output.

## Credits

Li Xi Yuan and Kumaravel Vignesh. NUS CG2028 Computer Organization, AY 2021/22, Semester 2. Coursework materials are credited in the source headers.
