cmake_minimum_required(VERSION 3.20)
project(AionexDesktopWindows VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Windows specific settings
if(WIN32)
    add_definitions(-DWIN32_LEAN_AND_MEAN)
    set(CMAKE_WINDOWS_EXPORT_ALL_SYMBOLS ON)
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

# Link libraries
target_link_libraries(aionex-desktop
    
)

# Install
install(TARGETS aionex-desktop DESTINATION bin)
