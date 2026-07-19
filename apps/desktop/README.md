# Desktop Application

AIONEX desktop application for Windows, macOS, and Linux platforms.

## Structure

\\\
desktop/
├── windows/     # Windows-specific code (Win32/C++)
├── linux/       # Linux-specific code (Qt/C++)
├── macos/       # macOS-specific code (Cocoa/Obj-C++)
└── shared/      # Cross-platform shared code
\\\

## Technologies

| Platform | Framework | Language |
|----------|-----------|----------|
| Windows | Win32 / .NET | C++ / C# |
| Linux | Qt 6 | C++ |
| macOS | Cocoa / Swift | Objective-C++ / Swift |

## Building

### Windows
\\\ash
cd apps/desktop/windows
mkdir build && cd build
cmake ..
cmake --build . --config Release
\\\

### Linux
\\\ash
cd apps/desktop/linux
mkdir build && cd build
cmake ..
make
\\\

### macOS
\\\ash
cd apps/desktop/macos
mkdir build && cd build
cmake ..
make
\\\

## Development

1. Choose your target platform
2. Build using CMake
3. Follow platform-specific guidelines
4. Use shared code where possible
