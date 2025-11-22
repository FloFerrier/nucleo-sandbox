# Nucleo Sandbox
## Prerequisites
### Hardware
Nucleo-f446re

### Tools
This framework is cross-platform, it is supported by Linux and Windows (other OS have not been tested but should work).
Download all tools listed in the following table.

| Name                     | Version   | URL                                                               |
|--------------------------|-----------|-------------------------------------------------------------------|
| CMake                    | 3.31.2    | https://cmake.org/download/                                       |
| Ninja                    | 1.12.1    | https://github.com/ninja-build/ninja/releases                     |
| Arm-none-eabi-toolchain  | 13.3.Rel1 | https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads |
| Openocd                  | 0.12.0    | https://openocd.org/pages/getting-openocd.html                    |
| Clang                    | 20.1.0    |                                                                   |

Once downloaded, install the tools and add the path to the toll binaries to the PATH environment variable.
After that, check that the tools are available by opening a console (Git Bash or Powershell on Windows, Bash on Linux).

```bash
$ cmake --version
cmake version 3.31.2
#####################
$ ninja --version
1.12.1
#####################
$ arm-none-eabi-gcc --version
arm-none-eabi-gcc.exe (Arm GNU Toolchain 13.3.Rel1(Build arm-13.24))
#####################
$ openocd --version
xPack Open On-Chip Debugger 0.12.0
#####################
$ clang --version
clang version 20.1.0
Target: x86_64-pc-windows-msvc
Thread model: posix
InstalledDir: ...
```

Nucleo board from ST, need install drivers on the host :
https://www.st.com/en/development-tools/stsw-link009.html

## Build system
CMake allows to be cross-platform and manage the build system on 3 steps :
1. Configure : Detect the architecture and toolchains, find dependencies and write build tool files.
2. Build : Compile and link binaries
3. Run : Launch application or test suite.

### Configure step
At the top of project, enter the following command to display available preset :

```bash
$ cmake --list-presets
Available configure presets:

  "Debug firmware" - Build debug firmware
```

#### Debug mode
```bash
$ cmake --preset "Debug firmware"
```

#### Test suite
```bash
$ cmake --preset
```

Note:
- Add ```--fresh``` to configure a fresh build tree, removing any existing cache file

### Build step
At root of project and after configuring, build binaries with the following command :
```bash
cmake --build <build_folder>
```

It is possible to build directly on the <build_folder>, follows the commands at the root of the project :
```bash
$ cd <build_folder>
$ cmake --build .
```

## Run step
### Flash firmware to the target
After building the cross-compiling firmware in Debug mode, flash it on the board with the following command :
```bash
$ cmake --build <build_folder> --target flash
```
Note:
- Need to plug the nucleo-board !

### Other commands
After configuring and at build time, available commands can be display with this command :
```bash
$ cmake --build <build_folder> --target help
```

No-exhaustive list :
```bash
$ cmake --build <build_folder> --target clean # Clean the build folder
```

### Launch test suite
Run all tests with verbose output :
```bash
ctest -V --test-dir build/test
```

### Open a debug session
First step is to open a debug session with openocd :
```bash
openocd -f config/openocd.cfg -c "setup stm32f4x stlink"
```
Second step is to open debugger :
```bash
arm-none-eabi-gdb bin/<firmware_name>.elf
(gdb) target extended-remote localhost:3333
(gdb) load
(gdb) monitor reset halt
```

Note:
- Add --tui for having UI GDB display on terminal