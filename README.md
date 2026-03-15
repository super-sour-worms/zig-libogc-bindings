# Bindings of libogc for Zig
libogc is a DevkitPro's library for developing homebrew software for the Nintendo GameCube and Wii. This project binds
libogc to the Zig Programming Language. It provides non-flat namespaces, Reader/Writer implementations, and other good
stuff.

It is early in development. API will change. Pull requests are welcomed. If functionality you need is not binded,
feel free to open an issue.

## Status of bindings by subsystem
| Subsystem                        | Status | Details                                                                                  |
|----------------------------------|--------|------------------------------------------------------------------------------------------|
| Audio                            | Good   | Lacks one function, may requere stylistic improvements                                   |
| Video                            | Usable | Lacks functions and enums, but basic functionality is here, needs stylistic improvements |
| GX (Graphics)                    | WIP    | Only basic functionality binded, requeres runtime anti-footgun checks                    |
| Console                          | Good   | Mostly binded, but may requere some improvements here and there                          |
| USB Gecko (Debug Interface)      | Good   | Lacks documentation                                                                      |
| IPC (Communication with Starlet) | WIP    | Only direct externs from original header, requeres better API                            |
| TPL (Texture ??)                 | Good   | Lacks documentation                                                                      |
| System                           | WIP    | Only basic functionality                                                                 |
| DSP                              | WIP    | Some functions are not binded                                                            |
| EXI (Memory Cards)               | WIP    | Not even bare minimum                                                                    |
| GU (Linear Algebra)              | WIP    | Mostly unbinded                                                                          |
| WiiUse (Wii Remotes)             | Usable | Only WiiMote functionality binded                                                        |

## How to integrate it in your project
Module name is "libogc_bindings". If you are new to Zig, and dont know how to import external modules check out
[Zig Modules 101](https://amustaque97.github.io/zig-modules-101/). With module imported you need to configure your
build target in build.zig:
```zig
    const target = b.standardTargetOptions(.{ .default_target = .{
        .cpu_arch = .powerpc,
        .cpu_model = .{ .explicit = &std.Target.powerpc.cpu.@"750" },
        .os_tag = .freestanding,
        .abi = .eabihf,
        .ofmt = .elf,
    } });
```
After that you should be able to build your zig code into an object, and link that object with DevkitPro's toolchain.
The samples are avaliable in the samples directory, but please note, that API is unstable, and may change in future.

## TODO
I plan to add runtime anti-footgun sanity checks in the debug build mode in places where bugs result in hanging
hardware. I work on a project setup has panic handler out of the box and uses only zig build system, but its
not ready yet.

## License
This library is released under the GNU LGPL version 3 or later.
