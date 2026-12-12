cmake_minimum_required(VERSION 3.16)

project(penguin CXX)

# Set the default build the to Debug if it's not set on the command line.
# This is not done for multi configuration generator like Visual Studio
# (detected thought CMAKE_CONFIGURATION_TYPES).
if (NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Debug" CACHE STRING "Build type" FORCE)

    # Set the possible values of build type for cmake-gui/ccmake
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
                 "Debug" "Release" "MinSizeRel" "RelWithDebInfo")
endif()

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if (MSVC)
    # warning level 4 and all warnings as errors
    add_compile_options(/W4 /WX)
else ()
    # lots of warnings and all warnings as errors
    add_compile_options(-Wall -Wextra -pedantic -Werror)
endif ()

add_library(penguin_lib OBJECT
    src/Square.cpp
    src/Move.cpp
    src/Piece.cpp
    src/Board.cpp
    src/CastlingRights.cpp
    src/Fen.cpp
    src/PrincipalVariation.cpp
    src/Engine.cpp
    src/EngineFactory.cpp
    src/Uci.cpp
    src/Evaluate.cpp
    src/MoveGenerator.cpp)

target_include_directories(penguin_lib PUBLIC include)

add_executable(penguin src/Main.cpp)
target_link_libraries(penguin penguin_lib)

include(CTest)
# The tests depend on the Catch2 submodule under Tests/Catch2. Only build them
# when it has been checked out, so a plain checkout can still build the engine.
if (EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/Tests/Catch2/CMakeLists.txt")
    add_subdirectory(Tests/)
else ()
    message(WARNING "Tests/Catch2 submodule is missing; skipping tests. "
                    "Run 'git submodule update --init --recursive' to enable them.")
endif ()
