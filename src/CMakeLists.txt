set(BUILD_TARGET firmware)

add_executable(${BUILD_TARGET})

target_sources(${BUILD_TARGET} PRIVATE
    ${CMAKE_SOURCE_DIR}/config/startup_template.s
    main.c
)

target_compile_options(${BUILD_TARGET} PRIVATE
    -mcpu=cortex-m4
    -mfpu=fpv4-sp-d16
    -mfloat-abi=hard
    -mthumb
    -fdata-sections
    -ffunction-sections
    -Wl,--gc-sections
    -std=c99
    -Wall
    -Wextra
    -Werror
    -Og
    -g
    -DDEBUG
)

target_link_options(${BUILD_TARGET} PRIVATE
    -T ${CMAKE_SOURCE_DIR}/config/linker_template.ld
    -mcpu=cortex-m4
    -mfpu=fpv4-sp-d16
    -mfloat-abi=hard
    -mthumb
    -specs=nano.specs
    -specs=nosys.specs
    -Wl,-Map=output.map,--cref
    -Wl,--print-memory-usage
)

find_program(OPENOCD_Executable Name openocd REQUIRED)

add_custom_target(flash
    COMMAND ${OPENOCD_Executable} -f ${CMAKE_SOURCE_DIR}/config/openocd.cfg -c "setup stm32f4x stlink" -c "program_release ${CMAKE_CURRENT_BINARY_DIR}/${BUILD_TARGET}.elf"
    DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/${BUILD_TARGET}.elf
)