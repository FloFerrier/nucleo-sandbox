cmake_minimum_required(VERSION 3.20)

project(MCU_Project ASM C)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

include(FetchContent)

if(CMAKE_CROSSCOMPILING)

	message("Cross-compiling toolchain is detected, the firmware will be build")
	include(cmake/stm32f4-hal.cmake)
	add_subdirectory(src)
	add_subdirectory(third-party)

else()

	message("Native toolchain is detected, the test suite will be build")

	# set(CMAKE_C_STANDARD 99)
	# set(CMAKE_C_STANDARD_REQUIRED ON)
	# set(CMAKE_C_EXTENSIONS ON)
	# include(cmake/code-coverage.cmake)

	include(CTest)
    include(cmake/unity.cmake)
	add_subdirectory(test)

endif()