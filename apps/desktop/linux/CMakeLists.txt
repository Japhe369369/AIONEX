cmake_minimum_required(VERSION 3.20)
project(AionexDesktopLinux VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Linux specific settings
if(UNIX AND NOT APPLE)
    find_package(Qt6 REQUIRED COMPONENTS Core Widgets)
endif()

# Source files
set(SOURCES
    src/main.cpp
    src/window.cpp
    src/app.cpp
)

set(HEADERS
    include/window.h
    include/app.h
)

# Executable
add_executable(aionex-desktop  )

# Include directories
target_include_directories(aionex-desktop PRIVATE include)

# Link Qt libraries
if(UNIX AND NOT APPLE)
    target_link_libraries(aionex-desktop Qt6::Core Qt6::Widgets)
endif()

# Install
install(TARGETS aionex-desktop DESTINATION bin)
