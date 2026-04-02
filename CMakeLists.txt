set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_VERSION 1)
cmake_minimum_required(VERSION 3.30)

# specify cross-compilers and tools
include(cmake/toolchain.cmake)

# project settings
set(TARGET_NAME "ML307C_APP")
project(${TARGET_NAME} C CXX ASM)
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_C_STANDARD 11)

set(CMAKE_COMPILE_WARNING_AS_ERROR ON)


# Enable assembler files preprocessing
add_compile_options($<$<COMPILE_LANGUAGE:ASM>:-x$<SEMICOLON>assembler-with-cpp>)

if ("${CMAKE_BUILD_TYPE}" STREQUAL "Release")
    message(STATUS "Maximum optimization for speed")
    add_compile_options(-Ofast)
elseif ("${CMAKE_BUILD_TYPE}" STREQUAL "RelWithDebInfo")
    message(STATUS "Maximum optimization for speed, debug info included")
    add_compile_options(-Ofast -g)
elseif ("${CMAKE_BUILD_TYPE}" STREQUAL "MinSizeRel")
    message(STATUS "Maximum optimization for size")
    add_compile_options(-Os)
else ()
    message(STATUS "Minimal optimization, debug info included")
    add_compile_options(-Og -g)
endif ()

add_compile_definitions(-D_SYS_SELECT_H )

include(cmake/environConfig.cmake)

add_link_options(-Wl,-Map=${IMAGE_DIR}/${TARGET_NAME}.map)
add_link_options(-T ${LINKER_SCRIPT})

include(cmake/sdk.cmake)

add_executable(${PROJECT_NAME} src/demo_main.c)
target_link_libraries(${PROJECT_NAME} PUBLIC
        ${PROJECT_NAME}_SDK
)


include(cmake/generatePkg.cmake)