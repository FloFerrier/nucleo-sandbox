add_executable(firmware)

target_sources(firmware PRIVATE
    main.c
)

target_link_libraries(firmware PRIVATE
    stm32f4_hal_driver
)

target_compile_options(firmware PRIVATE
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

target_link_options(firmware PRIVATE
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
    COMMAND ${OPENOCD_Executable} -f ${CMAKE_SOURCE_DIR}/config/openocd.cfg -c "setup stm32f4x stlink" -c "program_release $<TARGET_FILE:firmware>"
)