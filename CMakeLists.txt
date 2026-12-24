cmake_minimum_required(VERSION 3.20)
project(MBAObfuscatorPass LANGUAGES C CXX)

find_package(LLVM REQUIRED CONFIG)
message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")

add_definitions(${LLVM_DEFINITIONS})
include_directories(${LLVM_INCLUDE_DIRS})

add_library(MBAObfuscatorPass MODULE src/MBAObfuscatorPass.cpp)
set_target_properties(MBAObfuscatorPass PROPERTIES
    CXX_STANDARD 17
    CXX_STANDARD_REQUIRED ON
    PREFIX ""
)
