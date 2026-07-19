cmake_minimum_required(VERSION 3.20)
project(AionexDesktopMacOS VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# macOS specific settings
if(APPLE)
    set(CMAKE_OSX_DEPLOYMENT_TARGET "11.0" CACHE STRING "" FORCE)
    set(CMAKE_XCODE_ATTRIBUTE_CODE_SIGN_IDENTITY "")
endif()

# Source files
set(SOURCES
    src/main.cpp
    src/window.mm
    src/app.mm
)

set(HEADERS
    include/window.h
    include/app.h
)

# Executable
add_executable(aionex-desktop  )

# Include directories
target_include_directories(aionex-desktop PRIVATE include)

# Link frameworks
if(APPLE)
    target_link_libraries(aionex-desktop
        "-framework Cocoa"
        "-framework Foundation"
    )
endif()

# Install
install(TARGETS aionex-desktop DESTINATION bin)
