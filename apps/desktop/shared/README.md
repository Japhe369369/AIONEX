# Shared Desktop Code

This directory contains code shared across all desktop platforms (Windows, Linux, macOS).

## Structure

- \src/\ - Shared source code
- \include/\ - Shared header files
- \esources/\ - Shared resources (images, fonts, etc.)
- \	ests/\ - Shared test files

## Usage

Each platform-specific application should reference this shared code.

## Dependencies

- C++17 or higher
- CMake 3.20+
- Platform-specific frameworks (Qt, Cocoa, Win32)
