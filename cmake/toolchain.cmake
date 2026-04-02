include_guard(GLOBAL)

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CMAKE_SYSTEM_NAME "Generic-ELF")
set(CMAKE_SYSTEM_PROCESSOR "ARM")

if (DEFINED ENV{GCC_ARM_TOOLCHAIN})
    set(GCC_ARM_TOOLCHAIN $ENV{GCC_ARM_TOOLCHAIN})
else ()
    set(GCC_ARM_TOOLCHAIN "${CMAKE_CURRENT_LIST_DIR}/../SDK/tools/toolchain/gcc-arm-none-eabi")
endif ()

LIST(APPEND CMAKE_PROGRAM_PATH ${GCC_ARM_TOOLCHAIN})
set(GCC_TARGET_TRIPLE arm-none-eabi)
set(GCC_ARM_TOOLCHAIN_PREFIX ${GCC_TARGET_TRIPLE})


set(CMAKE_C_COMPILER_TARGET "arm-none-eabi")
set(CMAKE_CXX_COMPILER_TARGET "arm-none-eabi")
set(CMAKE_ASM_COMPILER_TARGET "arm-none-eabi")
set(CMAKE_AR_TARGET "arm-none-eabi")


# C/C++ toolchain
set(GCC_ARM_SYSROOT "${GCC_ARM_TOOLCHAIN}/${GCC_ARM_TOOLCHAIN_PREFIX}")
set(CMAKE_FIND_ROOT_PATH ${GCC_ARM_TOOLCHAIN}/bin)

find_program(C_COMPILER_FULL_PATH NAMES ${CMAKE_C_COMPILER_TARGET}-gcc PATHS ${GCC_ARM_TOOLCHAIN}/bin)
if (NOT C_COMPILER_FULL_PATH)
    message(FATAL_ERROR "Cross-compiler for ${CMAKE_C_COMPILER_TARGET} not found")
endif ()
set(CMAKE_C_COMPILER ${C_COMPILER_FULL_PATH})

find_program(CXX_COMPILER_FULL_PATH NAMES ${CMAKE_CXX_COMPILER_TARGET}-g++ PATHS ${GCC_ARM_TOOLCHAIN}/bin)
if (NOT CXX_COMPILER_FULL_PATH)
    message(FATAL_ERROR "Cross-compiler for ${CMAKE_CXX_COMPILER_TARGET} not found")
endif ()
set(CMAKE_CXX_COMPILER ${CXX_COMPILER_FULL_PATH})


find_program(AR_FULL_PATH NAMES ${CMAKE_AR_TARGET}-ar PATHS ${GCC_ARM_TOOLCHAIN}/bin)
if (NOT AR_FULL_PATH)
    message(FATAL_ERROR "Cross-compiler for ${CMAKE_AR_TARGET} not found")
endif ()
set(CMAKE_AR ${AR_FULL_PATH})

# Search for programs in the build host directories
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
# For libraries and headers in the target directories
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)

add_link_options(-mcpu=cortex-r5 -mtune=generic-armv7-r -Wl,--gc-sections,--print-memory-usage -mno-unaligned-access -nostartfiles --specs=nosys.specs)
set(CMAKE_C_FLAGS "-mthumb-interwork -std=gnu11 -mcpu=cortex-r5 -mno-unaligned-access  -Wall -ffunction-sections -fdata-sections -Os")
set(CMAKE_CXX_FLAGS  "-fno-exceptions")