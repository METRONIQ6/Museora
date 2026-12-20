cmake_minimum_required(VERSION 3.16)
project(MuseoraBackend VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Crow requires standalone Asio
add_compile_definitions(ASIO_STANDALONE)
if(WIN32)
    add_compile_definitions(_WIN32_WINNT=0x0601 WIN32_LEAN_AND_MEAN NOMINMAX)
endif()

find_package(Threads REQUIRED)

# Locate SQLite3 (works on MSYS2 UCRT64, Linux, and macOS)
find_path(SQLITE3_INCLUDE_DIR sqlite3.h
    HINTS "C:/msys64/ucrt64/include" "/usr/include" "/usr/local/include"
)
find_library(SQLITE3_LIBRARY NAMES sqlite3
    HINTS "C:/msys64/ucrt64/lib" "/usr/lib" "/usr/local/lib"
)
find_path(ASIO_INCLUDE_DIR asio.hpp
    HINTS "${CMAKE_CURRENT_SOURCE_DIR}/third_party" "C:/msys64/ucrt64/include" "/usr/include" "/usr/local/include"
)

if(NOT SQLITE3_INCLUDE_DIR OR NOT SQLITE3_LIBRARY)
    message(FATAL_ERROR "SQLite3 not found. Install libsqlite3-dev (Linux) or mingw-w64-ucrt-x86_64-sqlite3 (Windows MSYS2).")
endif()
if(NOT ASIO_INCLUDE_DIR)
    message(FATAL_ERROR "Standalone Asio not found.")
endif()

set(MUSEORA_INCLUDE_DIRS
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${CMAKE_CURRENT_SOURCE_DIR}/models
    ${CMAKE_CURRENT_SOURCE_DIR}/services
    ${CMAKE_CURRENT_SOURCE_DIR}/controllers
    ${CMAKE_CURRENT_SOURCE_DIR}/routes
    ${CMAKE_CURRENT_SOURCE_DIR}/third_party
    ${SQLITE3_INCLUDE_DIR}
    ${ASIO_INCLUDE_DIR}
)

add_library(museora_core STATIC
    src/Database.cpp
    src/HeritageService.cpp
)
target_include_directories(museora_core PUBLIC ${MUSEORA_INCLUDE_DIRS})
target_link_libraries(museora_core PUBLIC ${SQLITE3_LIBRARY} Threads::Threads)

add_executable(museora_server src/main.cpp)
target_link_libraries(museora_server PRIVATE museora_core)
if(WIN32)
    target_link_libraries(museora_server PRIVATE ws2_32 mswsock)
endif()

enable_testing()
add_executable(museora_tests tests/test_backend.cpp)
target_link_libraries(museora_tests PRIVATE museora_core)
if(WIN32)
    target_link_libraries(museora_tests PRIVATE ws2_32 mswsock)
endif()
add_test(NAME MuseoraBackendTests COMMAND museora_tests)
