find_program(CLANG_Executable Name clang REQUIRED)
set(CMAKE_C_COMPILER ${CLANG_Executable})
set(CMAKE_CXX_COMPILER ${CLANG_Executable})