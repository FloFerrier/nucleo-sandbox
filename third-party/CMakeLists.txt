add_library(stm32f4_hal_driver STATIC)

target_sources(stm32f4_hal_driver PRIVATE
    cmsis_device_f4/Source/Templates/system_stm32f4xx.c
    cmsis_device_f4/Source/Templates/gcc/startup_stm32f446xx.s
    stm32f4xx_hal_driver/Src/stm32f4xx_hal.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_cortex.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_dma.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_flash.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_gpio.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_pwr.c
    stm32f4xx_hal_driver/Src/stm32f4xx_hal_rcc.c
)

target_compile_options(stm32f4_hal_driver PRIVATE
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

target_include_directories(stm32f4_hal_driver PUBLIC
    stm32f4xx_hal_driver/Inc
    stm32f4xx_hal_driver/Inc/Legacy
    cmsis_device_f4/Include
    arm_cmsis_5/CMSIS/Core/Include
    .
)

target_compile_definitions(stm32f4_hal_driver PUBLIC
    -DSTM32F446xx
    -DUSE_HAL_DRIVER
)